import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'approval_service.dart';
import 'audit_service.dart';
import 'user_service.dart';

/// Evidence files on approval requests: upload tickets, confirmed uploads
/// (type/size/hash validated server-side), and authorized downloads.
class EvidenceService {
  EvidenceService(this.session)
    : users = UserService(session),
      approvals = ApprovalService(session),
      audit = AuditService(session);

  final Session session;
  final UserService users;
  final ApprovalService approvals;
  final AuditService audit;

  static const _allowedExtensions = {
    'pdf': 'application/pdf',
    'txt': 'text/plain',
    'json': 'application/json',
    'yaml': 'application/yaml',
    'yml': 'application/yaml',
    'csv': 'text/csv',
  };
  static const _maxBytes = 5 * 1024 * 1024;

  /// Admin: upload ticket for an evidence file on a pending request. The
  /// declared size and extension are checked before any upload is allowed.
  Future<EvidenceUploadTicket> uploadTicket({
    required int requestId,
    required String fileName,
    int? fileSizeBytes,
  }) async {
    await users.requireRole({UserRole.admin});
    final request = await _requestOrThrow(requestId);
    await approvals.ensurePending(request);

    if (fileSizeBytes != null && fileSizeBytes > _maxBytes) {
      throw QuorumException(
        message:
            'File too large. Evidence must be '
            '${_maxBytes ~/ (1024 * 1024)} MB or smaller.',
      );
    }

    final ext = _checkedExtension(fileName);
    final path =
        'requests/${request.id}/evidence-${_nonce().toLowerCase()}.$ext';
    final uploadDescription = await session.storage.createUploadDescription(
      storageId: 'private',
      path: path,
    );
    return EvidenceUploadTicket(
      uploadDescription: uploadDescription,
      path: path,
    );
  }

  /// Admin: confirm an upload — verifies the stored file's size, computes
  /// its SHA-256, records an EvidenceFile row, and attaches it to the
  /// request. Oversized files are deleted (fail closed).
  Future<RoomState> confirmUpload({
    required int requestId,
    required String path,
    required String fileName,
  }) async {
    final user = await users.requireRole({UserRole.admin});
    final request = await _requestOrThrow(requestId);
    await approvals.ensurePending(request);

    if (!path.startsWith('requests/$requestId/') || path.contains('..')) {
      throw QuorumException(message: 'Invalid evidence path.');
    }
    final pathExt = path.split('.').last.toLowerCase();
    if (!_allowedExtensions.containsKey(pathExt)) {
      throw QuorumException(message: 'Invalid evidence file type.');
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
    if (uploaded.lengthInBytes > _maxBytes) {
      await session.storage.deleteFile(storageId: 'private', path: path);
      throw QuorumException(
        message:
            'File too large. Evidence must be '
            '${_maxBytes ~/ (1024 * 1024)} MB or smaller.',
      );
    }

    final cleanName = fileName.trim().replaceAll(RegExp(r'[\\/]'), ' ');
    final ext = path.split('.').last.toLowerCase();
    await EvidenceFile.db.insertRow(
      session,
      EvidenceFile(
        requestId: requestId,
        fileName: cleanName,
        mimeType: _allowedExtensions[ext] ?? 'application/octet-stream',
        sizeBytes: uploaded.lengthInBytes,
        storagePath: path,
        sha256Hash: sha256
            .convert(
              uploaded.buffer.asUint8List(
                uploaded.offsetInBytes,
                uploaded.lengthInBytes,
              ),
            )
            .toString(),
        uploadedBy: user.authUserId,
      ),
    );

    request
      ..evidencePath = path
      ..evidenceName = cleanName;
    await ApprovalRequest.db.updateRow(session, request);
    await audit.append(
      requestId: requestId,
      authUserId: user.authUserId,
      action: 'evidence_attached',
      details: '"${request.title}" evidence=$cleanName',
    );
    return approvals.roomState(request);
  }

  /// Download URL for a request's evidence. Allowed for admins and seated
  /// approvers only — auditors read the audit log, not the files.
  Future<String> downloadUrl(int requestId) async {
    final user = await users.requireUser();
    final request = await _requestOrThrow(requestId);
    if (request.evidencePath == null) {
      throw QuorumException(message: 'No evidence attached.');
    }

    final isAdmin = user.role == UserRole.admin;
    final seat = await RequestApprover.db.findFirstRow(
      session,
      where: (t) =>
          t.requestId.equals(requestId) & t.authUserId.equals(user.authUserId),
    );
    if (!isAdmin && seat == null) {
      throw QuorumException(message: 'You cannot access this evidence.');
    }

    final url = await session.storage.temporaryDownloadUrl(
      storageId: 'private',
      path: request.evidencePath!,
    );
    return url.toString();
  }

  String _checkedExtension(String fileName) {
    final trimmed = fileName.trim();
    if (trimmed.isEmpty || !trimmed.contains('.')) {
      throw QuorumException(message: 'Invalid file name.');
    }
    final ext = trimmed.split('.').last.toLowerCase();
    if (!_allowedExtensions.containsKey(ext)) {
      throw QuorumException(
        message:
            'File type not allowed. Use one of: '
            '${_allowedExtensions.keys.join(', ')}.',
      );
    }
    return ext;
  }

  String _nonce() {
    const alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = Random.secure();
    return List.generate(
      8,
      (_) => alphabet[random.nextInt(alphabet.length)],
    ).join();
  }

  Future<ApprovalRequest> _requestOrThrow(int requestId) async {
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) {
      throw QuorumException(message: 'Request not found.');
    }
    return request;
  }
}
