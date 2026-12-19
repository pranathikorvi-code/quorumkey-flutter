import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'audit_service.dart';
import 'rotating_code_service.dart';
import 'user_service.dart';

/// Approval request lifecycle: creation, room state, signing, the coordinated
/// signal, rejection, archiving, and expiry. All permission and quorum rules
/// are enforced here, server-side and fail-closed.
class ApprovalService {
  ApprovalService(this.session)
    : users = UserService(session),
      audit = AuditService(session),
      codes = RotatingCodeService(session);

  final Session session;
  final UserService users;
  final AuditService audit;
  final RotatingCodeService codes;

  static const _signPayloadPrefix = 'QuorumKey/approval/v1';
  static const _roomCodeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const _requestLifetime = Duration(minutes: 10);
  static const _motionWindow = Duration(seconds: 30);

  /// Statuses that refuse new room entry. Approved rooms stay viewable so
  /// participants can see the final result; every closed request is denied.
  static const _entryDenied = {
    ApprovalStatus.archived,
    ApprovalStatus.rejected,
    ApprovalStatus.expired,
    ApprovalStatus.cancelled,
  };

  /// Statuses that also cut off rooms already open: archived/cancelled
  /// requests are closed records — only the audit log keeps them.
  static const _accessDenied = {
    ApprovalStatus.archived,
    ApprovalStatus.cancelled,
  };

  /// Admin: create a banking approval request and seat every approver.
  Future<CreatedRequest> createRequest({
    required String title,
    required String description,
    required String changesSummary,
    required String productName,
    required BankGroup bankGroup,
    required String targetEnvironment,
  }) async {
    final user = await users.requireRole({UserRole.admin});

    final approvers = await AppUser.db.find(
      session,
      where: (t) => t.role.equals(UserRole.approver),
    );
    if (approvers.isEmpty) {
      throw QuorumException(message: 'No approver accounts exist yet.');
    }

    final roomCode = await _uniqueRoomCode();
    final expiresAt = DateTime.now().add(_requestLifetime);
    final requestHash = computeRequestHash(
      title: title,
      description: description,
      changesSummary: changesSummary,
      productName: productName,
      bankGroup: bankGroup,
      targetEnvironment: targetEnvironment,
      requestedByAuthUserId: user.authUserId,
      roomCode: roomCode,
    );

    final request = await ApprovalRequest.db.insertRow(
      session,
      ApprovalRequest(
        title: title.trim(),
        description: description.trim(),
        changesSummary: changesSummary.trim(),
        productName: productName.trim(),
        bankGroup: bankGroup,
        targetEnvironment: targetEnvironment.trim(),
        requestedByAuthUserId: user.authUserId,
        requestedByName: user.displayName,
        roomCode: roomCode,
        requestHash: requestHash,
        expiresAt: expiresAt,
      ),
    );

    for (final approver in approvers) {
      await RequestApprover.db.insertRow(
        session,
        RequestApprover(
          requestId: request.id!,
          authUserId: approver.authUserId,
          displayName: approver.displayName,
        ),
      );
    }

    await audit.append(
      requestId: request.id,
      authUserId: user.authUserId,
      action: 'request_created',
      details:
          '"${request.title}" room=$roomCode quorum=${approvers.length} '
          'group=${bankGroup.name}',
    );

    return CreatedRequest(
      requestId: request.id!,
      roomCode: roomCode,
      requestHash: requestHash,
      expiresAt: expiresAt,
    );
  }

  /// List pending approval requests (for homes / join screens). Auditors
  /// only read the audit log — they must not enumerate live requests.
  Future<List<RequestSummary>> listActiveRequests() async {
    await users.requireRole({UserRole.admin, UserRole.approver});
    final requests = await ApprovalRequest.db.find(
      session,
      where: (t) => t.status.equals(ApprovalStatus.pending),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    final summaries = <RequestSummary>[];
    for (final request in requests) {
      if (await expireIfPastDue(request)) continue;
      summaries.add(await toSummary(request));
    }
    return summaries;
  }

  /// Join a room by its share code. Auditors cannot enter rooms, and closed
  /// requests (archived/rejected/expired/cancelled) refuse entry fail-closed
  /// with a permanent access_denied audit entry.
  Future<RoomState> joinRoom(String roomCode) async {
    final user = await users.requireRole({UserRole.admin, UserRole.approver});
    final code = roomCode.trim().toUpperCase();
    final request = await ApprovalRequest.db.findFirstRow(
      session,
      where: (t) => t.roomCode.equals(code),
    );
    if (request == null) {
      throw QuorumException(message: 'Room not found.');
    }
    if (_entryDenied.contains(request.status)) {
      await audit.append(
        requestId: request.id,
        authUserId: user.authUserId,
        action: 'access_denied',
        details:
            '${user.displayName} tried to join ${request.status.name} '
            'request "${request.title}" with room code $code',
      );
      throw QuorumException(
        message:
            'This request has been ${request.status.name} and can no '
            'longer be accessed.',
      );
    }
    return roomState(request);
  }

  /// Fetch live room state by request id (used for polling). Archived and
  /// cancelled requests are closed records and refuse access; rejected,
  /// expired, and approved rooms still return state so an open room can
  /// show its final result. Denials here are not audited — they are polls,
  /// not entry attempts (joinRoom logs those).
  Future<RoomState> getRoom(int requestId) async {
    await users.requireRole({UserRole.admin, UserRole.approver});
    final request = await _requestOrThrow(requestId);
    if (_accessDenied.contains(request.status)) {
      throw QuorumException(
        message:
            'This request has been ${request.status.name} and can no '
            'longer be accessed.',
      );
    }
    return roomState(request);
  }

  /// Register (or fetch) the caller's public signing key. Returns its id.
  Future<int> registerSigningKey(String publicKey) async {
    final user = await users.requireUser();
    final List<int> bytes;
    try {
      bytes = base64Decode(publicKey);
    } catch (_) {
      throw QuorumException(message: 'Invalid public key encoding.');
    }
    if (bytes.length != 32) {
      throw QuorumException(message: 'Invalid Ed25519 public key length.');
    }

    final existing = await SigningKey.db.findFirstRow(
      session,
      where: (t) =>
          t.authUserId.equals(user.authUserId) & t.publicKey.equals(publicKey),
    );
    if (existing != null) return existing.id!;

    final key = await SigningKey.db.insertRow(
      session,
      SigningKey(authUserId: user.authUserId, publicKey: publicKey),
    );
    return key.id!;
  }

  /// Sign a request with a device-held private key. Requires the current
  /// rotating room code plus a valid Ed25519 signature (fail-closed).
  Future<RoomState> signRequest({
    required int requestId,
    required int keyId,
    required String signature,
    required String accessCode,
  }) async {
    final user = await users.requireRole({UserRole.approver});
    final authUserId = user.authUserId;

    final request = await _requestOrThrow(requestId);
    await ensurePending(request);

    if (!await codes.verify(requestId, accessCode)) {
      throw QuorumException(
        message: 'Invalid or expired room access code.',
      );
    }

    final seat = await RequestApprover.db.findFirstRow(
      session,
      where: (t) =>
          t.requestId.equals(requestId) & t.authUserId.equals(authUserId),
    );
    if (seat == null) {
      throw QuorumException(message: 'You are not an assigned approver.');
    }
    if (seat.signature != null) {
      throw QuorumException(message: 'You already signed this request.');
    }

    final key = await SigningKey.db.findById(session, keyId);
    if (key == null || key.authUserId != authUserId) {
      throw QuorumException(message: 'Invalid signing key for this user.');
    }

    final payload = _signPayload(requestId, request.requestHash);
    final ok = await _verifySignature(
      publicKey: key.publicKey,
      signature: signature,
      payload: payload,
    );
    if (!ok) {
      throw QuorumException(message: 'Signature verification failed.');
    }

    seat
      ..signature = signature
      ..signedAt = DateTime.now();
    await RequestApprover.db.updateRow(session, seat);

    await audit.append(
      requestId: requestId,
      authUserId: authUserId,
      action: 'signature_added',
      details: '${user.displayName} signed',
    );

    final seats = await _seats(requestId);
    final signedCount = seats.where((s) => s.signature != null).length;
    if (seats.isNotEmpty && signedCount == seats.length) {
      await audit.append(
        requestId: requestId,
        authUserId: authUserId,
        action: 'signatures_complete',
        details:
            '$signedCount/${seats.length} signatures verified — awaiting coordinated signal',
      );
    }

    return roomState(request);
  }

  /// Approver: confirm the coordinated device signal for the active motion
  /// challenge. Only the server decides when quorum is reached.
  Future<RoomState> submitMotion({
    required int requestId,
    required String nonce,
    bool demoFallback = false,
  }) async {
    final user = await users.requireRole({UserRole.approver});
    final request = await _requestOrThrow(requestId);
    await ensurePending(request);

    final seat = await RequestApprover.db.findFirstRow(
      session,
      where: (t) =>
          t.requestId.equals(requestId) & t.authUserId.equals(user.authUserId),
    );
    if (seat == null) {
      throw QuorumException(message: 'You are not an assigned approver.');
    }
    if (seat.signature == null) {
      throw QuorumException(
        message: 'Sign the request before the signal step.',
      );
    }
    if (seat.motionConfirmedAt != null) {
      throw QuorumException(message: 'Signal already confirmed for this seat.');
    }
    if (request.motionNonce == null || request.motionNonce != nonce) {
      throw QuorumException(message: 'Invalid signal challenge.');
    }
    final deadline = request.motionDeadline;
    if (deadline == null || DateTime.now().isAfter(deadline)) {
      throw QuorumException(message: 'Signal window has closed.');
    }

    seat.motionConfirmedAt = DateTime.now();
    await RequestApprover.db.updateRow(session, seat);
    await audit.append(
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'motion_confirmed',
      details:
          '${user.displayName} ${demoFallback ? 'used the labeled demo fallback' : 'shake detected'}',
    );

    final seats = await _seats(requestId);
    final allSigned = seats.every((s) => s.signature != null);
    final allConfirmed = seats.every((s) => s.motionConfirmedAt != null);
    if (allSigned && allConfirmed) {
      request.status = ApprovalStatus.approved;
      await ApprovalRequest.db.updateRow(session, request);
      await audit.append(
        requestId: requestId,
        authUserId: user.authUserId,
        action: 'quorum_reached',
        details:
            '${seats.length}/${seats.length} signatures + coordinated signal — APPROVED',
      );
    }

    return roomState(request);
  }

  /// Reject a pending request. Allowed for assigned approvers and admins.
  Future<RoomState> rejectRequest(int requestId) async {
    final user = await users.requireUser();
    final request = await _requestOrThrow(requestId);
    await ensurePending(request);

    final isAdmin = user.role == UserRole.admin;
    final seat = await RequestApprover.db.findFirstRow(
      session,
      where: (t) =>
          t.requestId.equals(requestId) & t.authUserId.equals(user.authUserId),
    );
    if (!isAdmin && seat == null) {
      throw QuorumException(message: 'You cannot reject this request.');
    }

    request.status = ApprovalStatus.rejected;
    await ApprovalRequest.db.updateRow(session, request);
    await audit.append(
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'request_rejected',
      details: 'Rejected by ${user.displayName}',
    );
    return roomState(request);
  }

  /// Admin: archive a request. A pending request is closed immediately;
  /// finished requests are archived for the record. Audit entries remain.
  Future<RoomState> archiveRequest(int requestId) async {
    final user = await users.requireRole({UserRole.admin});
    final request = await _requestOrThrow(requestId);
    if (request.status == ApprovalStatus.archived) {
      throw QuorumException(message: 'Request is already archived.');
    }

    final previous = request.status;
    request.status = ApprovalStatus.archived;
    await ApprovalRequest.db.updateRow(session, request);
    await audit.append(
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'request_archived',
      details:
          '"${request.title}" archived by ${user.displayName} '
          '(was ${previous.name})',
    );
    return roomState(request);
  }

  /// Marks a pending request expired once its deadline has passed and writes
  /// the audit entry. Returns true when it just expired.
  Future<bool> expireIfPastDue(ApprovalRequest request) async {
    if (request.status != ApprovalStatus.pending ||
        !request.expiresAt.isBefore(DateTime.now())) {
      return false;
    }
    request.status = ApprovalStatus.expired;
    await ApprovalRequest.db.updateRow(session, request);
    await audit.append(
      requestId: request.id,
      authUserId: null,
      action: 'request_expired',
      details: '"${request.title}" expired',
    );
    return true;
  }

  /// Throws when the request is not pending or has passed its deadline.
  Future<void> ensurePending(ApprovalRequest request) async {
    if (request.status != ApprovalStatus.pending) {
      throw QuorumException(message: 'Request is ${request.status.name}.');
    }
    if (request.expiresAt.isBefore(DateTime.now())) {
      request.status = ApprovalStatus.expired;
      await ApprovalRequest.db.updateRow(session, request);
      await audit.append(
        requestId: request.id,
        authUserId: null,
        action: 'request_expired',
        details: '"${request.title}" expired',
      );
      throw QuorumException(message: 'Request expired.');
    }
  }

  /// Live room state DTO for a request row.
  Future<RoomState> roomState(ApprovalRequest request) async {
    await expireIfPastDue(request);

    final seats = await _seats(request.id!);
    final signedCount = seats.where((s) => s.signature != null).length;
    final allSigned = seats.isNotEmpty && signedCount == seats.length;
    final allMotionConfirmed = seats.every((s) => s.motionConfirmedAt != null);

    // Once every signature is verified, open (or rotate) the coordinated
    // signal window until all approver seats confirm it.
    if (request.status == ApprovalStatus.pending &&
        allSigned &&
        !allMotionConfirmed &&
        (request.motionNonce == null ||
            request.motionDeadline == null ||
            DateTime.now().isAfter(request.motionDeadline!))) {
      request.motionNonce = _newMotionNonce();
      request.motionDeadline = DateTime.now().add(_motionWindow);
      await ApprovalRequest.db.updateRow(session, request);
    }

    AppUser? user;
    try {
      user = await users.requireUser();
    } on QuorumException {
      user = null;
    }

    final mySeat = user == null
        ? null
        : seats.where((s) => s.authUserId == user!.authUserId).firstOrNull;

    final canSign =
        request.status == ApprovalStatus.pending &&
        mySeat != null &&
        mySeat.signature == null;

    final motionActive =
        request.status == ApprovalStatus.pending &&
        allSigned &&
        request.motionNonce != null &&
        request.motionDeadline != null &&
        DateTime.now().isBefore(request.motionDeadline!);
    final canSubmitMotion =
        motionActive &&
        user?.role == UserRole.approver &&
        mySeat != null &&
        mySeat.motionConfirmedAt == null;

    final access = await codes.current(request);
    // The rotating code is the requestor's second factor: only the admin
    // sees it. Approvers must be given the current code out-of-band, so it
    // can never be self-served from the room state.
    final isAdmin = user?.role == UserRole.admin;

    return RoomState(
      requestId: request.id!,
      title: request.title,
      description: request.description,
      changesSummary: request.changesSummary,
      productName: request.productName,
      bankGroup: request.bankGroup,
      targetEnvironment: request.targetEnvironment,
      status: request.status,
      roomCode: request.roomCode,
      requestHash: request.requestHash,
      expiresAt: request.expiresAt,
      requestedByName: request.requestedByName,
      quorumRequired: seats.length,
      signedCount: signedCount,
      currentUserRole: user?.role,
      currentUserName: user?.displayName,
      canSign: canSign,
      motionNonce: request.motionNonce,
      motionDeadline: request.motionDeadline,
      canSubmitMotion: canSubmitMotion,
      evidenceName: request.evidenceName,
      accessCode: isAdmin ? access.code : null,
      accessCodeExpiresAt: isAdmin ? access.expiresAt : null,
      approvers: seats
          .map(
            (s) => ApproverStatus(
              displayName: s.displayName,
              signed: s.signature != null,
              signedAt: s.signedAt,
              motionConfirmed: s.motionConfirmedAt != null,
              isCurrentUser: user != null && s.authUserId == user.authUserId,
            ),
          )
          .toList(),
    );
  }

  Future<RequestSummary> toSummary(ApprovalRequest request) async {
    final seats = await _seats(request.id!);
    return RequestSummary(
      requestId: request.id!,
      title: request.title,
      productName: request.productName,
      bankGroup: request.bankGroup,
      roomCode: request.roomCode,
      status: request.status,
      expiresAt: request.expiresAt,
      requestedByName: request.requestedByName,
      quorumRequired: seats.length,
      signedCount: seats.where((s) => s.signature != null).length,
    );
  }

  Future<ApprovalRequest> _requestOrThrow(int requestId) async {
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    return request;
  }

  Future<List<RequestApprover>> _seats(int requestId) =>
      RequestApprover.db.find(
        session,
        where: (t) => t.requestId.equals(requestId),
      );

  /// Canonical request hash — also used by demo seeding so seeded requests
  /// carry the same hash format real requests do.
  static String computeRequestHash({
    required String title,
    required String description,
    required String changesSummary,
    required String productName,
    required BankGroup bankGroup,
    required String targetEnvironment,
    required UuidValue requestedByAuthUserId,
    required String roomCode,
  }) {
    final canonical = [
      _signPayloadPrefix,
      'title=${title.trim()}',
      'description=${description.trim()}',
      'changes=${changesSummary.trim()}',
      'product=${productName.trim()}',
      'group=${bankGroup.name}',
      'target=${targetEnvironment.trim()}',
      'requestedBy=$requestedByAuthUserId',
      'roomCode=$roomCode',
    ].join('\n');
    return sha256.convert(utf8.encode(canonical)).toString();
  }

  String _signPayload(int requestId, String requestHash) =>
      '$_signPayloadPrefix\nrequestId=$requestId\nrequestHash=$requestHash';

  Future<bool> _verifySignature({
    required String publicKey,
    required String signature,
    required String payload,
  }) async {
    try {
      final algorithm = Ed25519();
      final key = SimplePublicKey(
        base64Decode(publicKey),
        type: KeyPairType.ed25519,
      );
      final sig = Signature(base64Decode(signature), publicKey: key);
      return await algorithm.verify(utf8.encode(payload), signature: sig);
    } catch (_) {
      return false;
    }
  }

  String _newMotionNonce() {
    final random = Random.secure();
    return List.generate(
      8,
      (_) => _roomCodeAlphabet[random.nextInt(_roomCodeAlphabet.length)],
    ).join();
  }

  Future<String> _uniqueRoomCode() async {
    final random = Random.secure();
    for (var attempt = 0; attempt < 10; attempt++) {
      final code = List.generate(
        6,
        (_) => _roomCodeAlphabet[random.nextInt(_roomCodeAlphabet.length)],
      ).join();
      final existing = await ApprovalRequest.db.findFirstRow(
        session,
        where: (t) => t.roomCode.equals(code),
      );
      if (existing == null) return code;
    }
    throw QuorumException(message: 'Could not allocate a room code.');
  }
}
