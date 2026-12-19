import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/approval_service.dart';
import '../services/audit_service.dart';
import '../services/evidence_service.dart';
import '../services/security_probe_service.dart';
import '../services/user_service.dart';

/// QuorumKey approval endpoints. Each method is a thin wrapper: it builds
/// the per-session services and delegates. All permission, role, quorum,
/// and fail-closed rules live in `lib/src/services/` — never here, and raw
/// database rows are never returned to clients.
class QuorumEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// The caller's sanitized profile, or null if they have no QuorumKey role.
  Future<ProfileView?> getMe(Session session) => UserService(session).profile();

  /// Admin: create a banking approval request.
  Future<CreatedRequest> createRequest(
    Session session, {
    required String title,
    required String description,
    required String changesSummary,
    required String productName,
    required BankGroup bankGroup,
    required String targetEnvironment,
  }) => ApprovalService(session).createRequest(
    title: title,
    description: description,
    changesSummary: changesSummary,
    productName: productName,
    bankGroup: bankGroup,
    targetEnvironment: targetEnvironment,
  );

  /// List pending approval requests.
  Future<List<RequestSummary>> listActiveRequests(Session session) =>
      ApprovalService(session).listActiveRequests();

  /// Join a room by its share code (admin/approver only).
  Future<RoomState> joinRoom(Session session, String roomCode) =>
      ApprovalService(session).joinRoom(roomCode);

  /// Fetch live room state by request id (admin/approver only).
  Future<RoomState> getRoom(Session session, int requestId) =>
      ApprovalService(session).getRoom(requestId);

  /// Register (or fetch) the caller's public signing key. Returns its id.
  Future<int> registerSigningKey(Session session, String publicKey) =>
      ApprovalService(session).registerSigningKey(publicKey);

  /// Sign a request. Requires the current rotating room access code and a
  /// valid device-held Ed25519 signature (fail-closed).
  Future<RoomState> signRequest(
    Session session, {
    required int requestId,
    required int keyId,
    required String signature,
    required String accessCode,
  }) => ApprovalService(session).signRequest(
    requestId: requestId,
    keyId: keyId,
    signature: signature,
    accessCode: accessCode,
  );

  /// Approver: confirm the coordinated device signal for the active window.
  Future<RoomState> submitMotion(
    Session session, {
    required int requestId,
    required String nonce,
    bool demoFallback = false,
  }) => ApprovalService(session).submitMotion(
    requestId: requestId,
    nonce: nonce,
    demoFallback: demoFallback,
  );

  /// Reject a pending request (assigned approver or admin).
  Future<RoomState> rejectRequest(Session session, int requestId) =>
      ApprovalService(session).rejectRequest(requestId);

  /// Admin: archive a request.
  Future<RoomState> archiveRequest(Session session, int requestId) =>
      ApprovalService(session).archiveRequest(requestId);

  /// Admin: upload ticket for an evidence file (type/size pre-checked).
  Future<EvidenceUploadTicket> getEvidenceUploadDescription(
    Session session,
    int requestId,
    String fileName, {
    int? fileSizeBytes,
  }) => EvidenceService(session).uploadTicket(
    requestId: requestId,
    fileName: fileName,
    fileSizeBytes: fileSizeBytes,
  );

  /// Admin: confirm an evidence upload (size + SHA-256 verified server-side).
  Future<RoomState> confirmEvidenceUpload(
    Session session,
    int requestId,
    String path,
    String fileName,
  ) => EvidenceService(session).confirmUpload(
    requestId: requestId,
    path: path,
    fileName: fileName,
  );

  /// Download URL for a request's evidence (authorized participants only).
  Future<String> getEvidenceDownload(Session session, int requestId) =>
      EvidenceService(session).downloadUrl(requestId);

  /// Admin/Auditor: sanitized audit log, newest first.
  Future<List<AuditEntryView>> listAudit(Session session) =>
      AuditService(session).list();

  /// Admin/Auditor: recompute the audit hash chain.
  Future<AuditChainResult> verifyAuditChain(Session session) =>
      AuditService(session).verify();

  /// Admin/Auditor: run a read-only fail-closed security probe.
  Future<SecurityProbeResult> runSecurityProbe(
    Session session, {
    required SecurityProbeKind kind,
    int? requestId,
  }) => SecurityProbeService(session).run(kind, requestId: requestId);

  /// Admin: sanitized list of all accounts for the team-access view.
  Future<List<UserDirectoryEntry>> listUserDirectory(Session session) =>
      UserService(session).listDirectory();

  /// Admin: archive or restore an account by email.
  Future<void> setUserArchived(
    Session session,
    String email, {
    required bool archived,
  }) => UserService(session).setArchived(email, archived);

  /// Delete the caller's account and all of their data in one step.
  Future<void> deleteMyAccount(Session session) =>
      UserService(session).deleteMyAccount();
}
