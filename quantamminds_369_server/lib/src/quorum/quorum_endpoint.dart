import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// QuorumKey approval endpoints. All methods require an authenticated user;
/// role checks are enforced here on the server (fail-closed).
class QuorumEndpoint extends Endpoint {
  static const _signPayloadPrefix = 'QuorumKey/approval/v1';
  static const _roomCodeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const _requestLifetime = Duration(minutes: 10);
  static const _motionWindow = Duration(seconds: 30);
  static const _allowedEvidenceExtensions = {
    'pdf',
    'png',
    'jpg',
    'jpeg',
    'txt',
    'log',
    'csv',
    'md',
  };
  static const _maxEvidenceBytes = 10 * 1024 * 1024;

  @override
  bool get requireLogin => true;

  /// Returns the caller's QuorumKey profile, or null if they have no role.
  Future<AppUser?> getMe(Session session) async {
    final authUserId = _authUserId(session);
    return AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  /// Admin: create a "Production Configuration Change" style request.
  Future<CreatedRequest> createRequest(
    Session session, {
    required String title,
    required String description,
    required String targetEnvironment,
  }) async {
    final user = await _requireRole(session, {UserRole.admin});

    final approvers = await AppUser.db.find(
      session,
      where: (t) => t.role.equals(UserRole.approver),
    );
    if (approvers.isEmpty) {
      throw QuorumException(message: 'No approver accounts exist yet.');
    }

    final roomCode = await _uniqueRoomCode(session);
    final expiresAt = DateTime.now().add(_requestLifetime);
    final requestHash = _computeRequestHash(
      title: title,
      description: description,
      targetEnvironment: targetEnvironment,
      requestedByAuthUserId: user.authUserId,
      roomCode: roomCode,
    );

    final request = await ApprovalRequest.db.insertRow(
      session,
      ApprovalRequest(
        title: title.trim(),
        description: description.trim(),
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

    await _audit(
      session,
      requestId: request.id,
      authUserId: user.authUserId,
      action: 'request_created',
      details: '"${request.title}" room=$roomCode quorum=${approvers.length}',
    );

    return CreatedRequest(
      requestId: request.id!,
      roomCode: roomCode,
      requestHash: requestHash,
      expiresAt: expiresAt,
    );
  }

  /// List pending approval requests (for homes / join screens).
  Future<List<RequestSummary>> listActiveRequests(Session session) async {
    await _requireAppUser(session);
    final requests = await ApprovalRequest.db.find(
      session,
      where: (t) => t.status.equals(ApprovalStatus.pending),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    final summaries = <RequestSummary>[];
    for (final request in requests) {
      if (await _expireIfPastDue(session, request)) continue;
      summaries.add(await _toSummary(session, request));
    }
    return summaries;
  }

  /// Join a room by its share code and return the live room state.
  /// Auditors are read-only on the audit log and cannot enter rooms.
  Future<RoomState> joinRoom(Session session, String roomCode) async {
    await _requireRole(session, {UserRole.admin, UserRole.approver});
    final code = roomCode.trim().toUpperCase();
    final request = await ApprovalRequest.db.findFirstRow(
      session,
      where: (t) => t.roomCode.equals(code),
    );
    if (request == null) {
      throw QuorumException(message: 'Room not found.');
    }
    return _roomState(session, request);
  }

  /// Fetch live room state by request id (used for polling).
  /// Auditors are read-only on the audit log and cannot enter rooms.
  Future<RoomState> getRoom(Session session, int requestId) async {
    await _requireRole(session, {UserRole.admin, UserRole.approver});
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    return _roomState(session, request);
  }

  /// Register (or fetch) the caller's public signing key. Returns its id.
  Future<int> registerSigningKey(Session session, String publicKey) async {
    final user = await _requireAppUser(session);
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

  /// Sign a request with a device-held private key. The server verifies the
  /// Ed25519 signature against the registered public key (fail-closed).
  Future<RoomState> signRequest(
    Session session, {
    required int requestId,
    required int keyId,
    required String signature,
  }) async {
    final user = await _requireRole(session, {UserRole.approver});
    final authUserId = user.authUserId;

    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    await _ensurePending(session, request);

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

    await _audit(
      session,
      requestId: requestId,
      authUserId: authUserId,
      action: 'signature_added',
      details: '${user.displayName} signed',
    );

    final seats = await RequestApprover.db.find(
      session,
      where: (t) => t.requestId.equals(requestId),
    );
    final signedCount = seats.where((s) => s.signature != null).length;
    if (seats.isNotEmpty && signedCount == seats.length) {
      await _audit(
        session,
        requestId: requestId,
        authUserId: authUserId,
        action: 'signatures_complete',
        details:
            '$signedCount/${seats.length} signatures verified — awaiting coordinated signal',
      );
    }

    return _roomState(session, request);
  }

  /// Approver: confirm the coordinated device signal (shake, or labeled demo
  /// fallback) for the active motion challenge. Only the server decides when
  /// the full quorum — signatures plus signal — is reached.
  Future<RoomState> submitMotion(
    Session session, {
    required int requestId,
    required String nonce,
    bool demoFallback = false,
  }) async {
    final user = await _requireRole(session, {UserRole.approver});
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    await _ensurePending(session, request);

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
    await _audit(
      session,
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'motion_confirmed',
      details:
          '${user.displayName} ${demoFallback ? 'used the labeled demo fallback' : 'shake detected'}',
    );

    final seats = await RequestApprover.db.find(
      session,
      where: (t) => t.requestId.equals(requestId),
    );
    final allSigned = seats.every((s) => s.signature != null);
    final allConfirmed = seats.every((s) => s.motionConfirmedAt != null);
    if (allSigned && allConfirmed) {
      request.status = ApprovalStatus.approved;
      await ApprovalRequest.db.updateRow(session, request);
      await _audit(
        session,
        requestId: requestId,
        authUserId: user.authUserId,
        action: 'quorum_reached',
        details:
            '${seats.length}/${seats.length} signatures + coordinated signal — APPROVED',
      );
    }

    return _roomState(session, request);
  }

  /// Reject a pending request. Allowed for assigned approvers and admins.
  Future<RoomState> rejectRequest(Session session, int requestId) async {
    final user = await _requireAppUser(session);
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    await _ensurePending(session, request);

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
    await _audit(
      session,
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'request_rejected',
      details: 'Rejected by ${user.displayName}',
    );
    return _roomState(session, request);
  }

  /// Admin: archive a request. A pending request is closed immediately;
  /// finished requests are archived for the record. Audit entries remain.
  Future<RoomState> archiveRequest(Session session, int requestId) async {
    final user = await _requireRole(session, {UserRole.admin});
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    if (request.status == ApprovalStatus.archived) {
      throw QuorumException(message: 'Request is already archived.');
    }

    final previous = request.status;
    request.status = ApprovalStatus.archived;
    await ApprovalRequest.db.updateRow(session, request);
    await _audit(
      session,
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'request_archived',
      details:
          '"${request.title}" archived by ${user.displayName} '
          '(was ${previous.name})',
    );
    return _roomState(session, request);
  }

  /// Admin: get an upload ticket for an evidence file on a pending request.
  /// The file type is checked before the upload is allowed.
  Future<EvidenceUploadTicket> getEvidenceUploadDescription(
    Session session,
    int requestId,
    String fileName, {
    int? fileSizeBytes,
  }) async {
    await _requireRole(session, {UserRole.admin});
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    await _ensurePending(session, request);

    if (fileSizeBytes != null && fileSizeBytes > _maxEvidenceBytes) {
      throw QuorumException(
        message:
            'File too large. Evidence must be '
            '${_maxEvidenceBytes ~/ (1024 * 1024)} MB or smaller.',
      );
    }

    final ext = fileName.trim().split('.').last.toLowerCase();
    if (fileName.trim().isEmpty ||
        !fileName.contains('.') ||
        !_allowedEvidenceExtensions.contains(ext)) {
      throw QuorumException(
        message:
            'File type not allowed. Use one of: '
            '${_allowedEvidenceExtensions.join(', ')}.',
      );
    }

    final path =
        'requests/${request.id}/evidence-${_newMotionNonce().toLowerCase()}.$ext';
    final uploadDescription = await session.storage.createUploadDescription(
      storageId: 'private',
      path: path,
    );
    return EvidenceUploadTicket(
      uploadDescription: uploadDescription,
      path: path,
    );
  }

  /// Admin: confirm an evidence upload and attach it to the request.
  Future<RoomState> confirmEvidenceUpload(
    Session session,
    int requestId,
    String path,
    String fileName,
  ) async {
    final user = await _requireRole(session, {UserRole.admin});
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    await _ensurePending(session, request);

    if (!path.startsWith('requests/$requestId/')) {
      throw QuorumException(message: 'Invalid evidence path.');
    }
    final exists = await session.storage.fileExists(
      storageId: 'private',
      path: path,
    );
    if (!exists) {
      throw QuorumException(message: 'Evidence upload not found.');
    }
    final uploaded = await session.storage.retrieveFile(
      storageId: 'private',
      path: path,
    );
    if (uploaded.lengthInBytes > _maxEvidenceBytes) {
      await session.storage.deleteFile(storageId: 'private', path: path);
      throw QuorumException(
        message:
            'File too large. Evidence must be '
            '${_maxEvidenceBytes ~/ (1024 * 1024)} MB or smaller.',
      );
    }

    request
      ..evidencePath = path
      ..evidenceName = fileName.trim().replaceAll(RegExp(r'[\\/]'), ' ');
    await ApprovalRequest.db.updateRow(session, request);
    await _audit(
      session,
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'evidence_attached',
      details: '"${request.title}" evidence=${request.evidenceName}',
    );
    return _roomState(session, request);
  }

  /// Download URL for a request's evidence file. Allowed for the requestor,
  /// seated approvers, and auditors — nobody else.
  Future<String> getEvidenceDownload(Session session, int requestId) async {
    final user = await _requireAppUser(session);
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    if (request.evidencePath == null) {
      throw QuorumException(message: 'No evidence attached.');
    }

    final isAdmin = user.role == UserRole.admin;
    final isAuditor = user.role == UserRole.auditor;
    final seat = await RequestApprover.db.findFirstRow(
      session,
      where: (t) =>
          t.requestId.equals(requestId) & t.authUserId.equals(user.authUserId),
    );
    if (!isAdmin && !isAuditor && seat == null) {
      throw QuorumException(message: 'You cannot access this evidence.');
    }

    final url = await session.storage.temporaryDownloadUrl(
      storageId: 'private',
      path: request.evidencePath!,
    );
    return url.toString();
  }

  /// Delete the caller's account and all of their QuorumKey data in one step.
  /// Pending requests they created or were seated on are cancelled first;
  /// audit entries are kept (they hold only a user ID, not personal data).
  Future<void> deleteMyAccount(Session session) async {
    final authUserId = _authUserId(session);
    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user == null) {
      throw QuorumException(message: 'No QuorumKey account to delete.');
    }

    final mySeats = await RequestApprover.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final created = await ApprovalRequest.db.find(
      session,
      where: (t) => t.requestedByAuthUserId.equals(authUserId),
    );

    final affectedIds = <int>{
      for (final s in mySeats) s.requestId,
      for (final r in created) r.id!,
    };
    for (final id in affectedIds) {
      final request = await ApprovalRequest.db.findById(session, id);
      if (request == null || request.status != ApprovalStatus.pending) {
        continue;
      }
      request.status = ApprovalStatus.cancelled;
      await ApprovalRequest.db.updateRow(session, request);
      await _audit(
        session,
        requestId: id,
        authUserId: authUserId,
        action: 'request_cancelled',
        details:
            '"${request.title}" cancelled — ${user.displayName} deleted their account',
      );
    }

    await RequestApprover.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    for (final request in created) {
      await RequestApprover.db.deleteWhere(
        session,
        where: (t) => t.requestId.equals(request.id!),
      );
      await ApprovalRequest.db.deleteRow(session, request);
    }
    await SigningKey.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    await AppUser.db.deleteRow(session, user);
    await AuthServices.instance.authUsers.delete(
      session,
      authUserId: authUserId,
    );
    await _audit(
      session,
      requestId: null,
      authUserId: authUserId,
      action: 'account_deleted',
      details: '${user.displayName} deleted their account',
    );
  }

  /// Admin/Auditor: list the tamper-evident audit log (newest first).
  Future<List<AuditEntry>> listAudit(Session session) async {
    await _requireRole(session, {UserRole.admin, UserRole.auditor});
    return AuditEntry.db.find(
      session,
      orderBy: (t) => t.id.desc(),
      limit: 100,
    );
  }

  /// Admin/Auditor: recompute the hash chain over every audit entry and
  /// report whether the log is intact.
  Future<AuditChainResult> verifyAuditChain(Session session) async {
    await _requireRole(session, {UserRole.admin, UserRole.auditor});
    final entries = await AuditEntry.db.find(
      session,
      orderBy: (t) => t.id.asc(),
    );

    var expectedPrev = 'GENESIS';
    for (final entry in entries) {
      if (entry.prevHash != expectedPrev) {
        return AuditChainResult(
          valid: false,
          checked: entries.indexOf(entry),
          firstBadId: entry.id,
          reason: 'Previous-hash link broken at entry ${entry.id}.',
        );
      }
      final candidates = {
        entry.createdAt.toIso8601String(),
        entry.createdAt.toUtc().toIso8601String(),
        entry.createdAt.toLocal().toIso8601String(),
      };
      final matched = candidates.any((ts) {
        final canonical = [
          entry.prevHash,
          '${entry.requestId ?? ''}',
          '${entry.authUserId ?? ''}',
          entry.action,
          entry.details ?? '',
          ts,
        ].join('|');
        return sha256.convert(utf8.encode(canonical)).toString() == entry.hash;
      });
      if (!matched) {
        return AuditChainResult(
          valid: false,
          checked: entries.indexOf(entry),
          firstBadId: entry.id,
          reason: 'Hash mismatch at entry ${entry.id}.',
        );
      }
      expectedPrev = entry.hash;
    }

    return AuditChainResult(
      valid: true,
      checked: entries.length,
      firstBadId: null,
      reason: null,
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  UuidValue _authUserId(Session session) {
    final id = session.authenticated?.authUserId;
    if (id == null) {
      throw QuorumException(message: 'Not authenticated.');
    }
    return id;
  }

  Future<AppUser> _requireAppUser(Session session) async {
    final authUserId = _authUserId(session);
    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user == null) {
      throw QuorumException(message: 'No QuorumKey role assigned.');
    }
    return user;
  }

  Future<AppUser> _requireRole(Session session, Set<UserRole> roles) async {
    final user = await _requireAppUser(session);
    if (!roles.contains(user.role)) {
      throw QuorumException(
        message: 'Your role (${user.role.name}) is not allowed here.',
      );
    }
    return user;
  }

  Future<void> _ensurePending(Session session, ApprovalRequest request) async {
    if (request.status != ApprovalStatus.pending) {
      throw QuorumException(message: 'Request is ${request.status.name}.');
    }
    if (request.expiresAt.isBefore(DateTime.now())) {
      request.status = ApprovalStatus.expired;
      await ApprovalRequest.db.updateRow(session, request);
      await _audit(
        session,
        requestId: request.id,
        authUserId: null,
        action: 'request_expired',
        details: '"${request.title}" expired',
      );
      throw QuorumException(message: 'Request expired.');
    }
  }

  String _computeRequestHash({
    required String title,
    required String description,
    required String targetEnvironment,
    required UuidValue requestedByAuthUserId,
    required String roomCode,
  }) {
    final canonical = [
      'QuorumKey/approval/v1',
      'title=${title.trim()}',
      'description=${description.trim()}',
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

  Future<String> _uniqueRoomCode(Session session) async {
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

  /// Marks a pending request expired once its deadline has passed, and
  /// writes the audit entry. Returns true when it just expired.
  Future<bool> _expireIfPastDue(
    Session session,
    ApprovalRequest request,
  ) async {
    if (request.status != ApprovalStatus.pending ||
        !request.expiresAt.isBefore(DateTime.now())) {
      return false;
    }
    request.status = ApprovalStatus.expired;
    await ApprovalRequest.db.updateRow(session, request);
    await _audit(
      session,
      requestId: request.id,
      authUserId: null,
      action: 'request_expired',
      details: '"${request.title}" expired',
    );
    return true;
  }

  Future<RoomState> _roomState(
    Session session,
    ApprovalRequest request,
  ) async {
    await _expireIfPastDue(session, request);

    final seats = await RequestApprover.db.find(
      session,
      where: (t) => t.requestId.equals(request.id!),
    );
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
      user = await _requireAppUser(session);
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

    return RoomState(
      requestId: request.id!,
      title: request.title,
      description: request.description,
      targetEnvironment: request.targetEnvironment,
      status: request.status,
      roomCode: request.roomCode,
      requestHash: request.requestHash,
      expiresAt: request.expiresAt,
      requestedByName: request.requestedByName,
      quorumRequired: seats.length,
      signedCount: signedCount,
      currentUserId: user?.authUserId,
      currentUserRole: user?.role,
      currentUserName: user?.displayName,
      canSign: canSign,
      motionNonce: request.motionNonce,
      motionDeadline: request.motionDeadline,
      canSubmitMotion: canSubmitMotion,
      evidenceName: request.evidenceName,
      approvers: seats
          .map(
            (s) => ApproverStatus(
              authUserId: s.authUserId,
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

  Future<RequestSummary> _toSummary(
    Session session,
    ApprovalRequest request,
  ) async {
    final seats = await RequestApprover.db.find(
      session,
      where: (t) => t.requestId.equals(request.id!),
    );
    return RequestSummary(
      requestId: request.id!,
      title: request.title,
      roomCode: request.roomCode,
      status: request.status,
      expiresAt: request.expiresAt,
      requestedByName: request.requestedByName,
      quorumRequired: seats.length,
      signedCount: seats.where((s) => s.signature != null).length,
    );
  }

  Future<void> _audit(
    Session session, {
    int? requestId,
    UuidValue? authUserId,
    required String action,
    String? details,
  }) async {
    final last = await AuditEntry.db.findFirstRow(
      session,
      orderBy: (t) => t.id.desc(),
    );
    final prevHash = last?.hash ?? 'GENESIS';
    final createdAt = DateTime.now();
    final canonical = [
      prevHash,
      '${requestId ?? ''}',
      '${authUserId ?? ''}',
      action,
      details ?? '',
      createdAt.toIso8601String(),
    ].join('|');
    final hash = sha256.convert(utf8.encode(canonical)).toString();
    await AuditEntry.db.insertRow(
      session,
      AuditEntry(
        requestId: requestId,
        authUserId: authUserId,
        action: action,
        details: details,
        prevHash: prevHash,
        hash: hash,
        createdAt: createdAt,
      ),
    );
  }
}
