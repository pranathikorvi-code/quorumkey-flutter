import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'rotating_code_service.dart';
import 'user_service.dart';

/// Read-only fail-closed probes for the Backend & Security view. Probes run
/// the same server-side checks real requests hit, but never mutate state:
/// no signatures are recorded, no seats change, nothing is approved.
class SecurityProbeService {
  SecurityProbeService(this.session);

  final Session session;

  /// Admin/Auditor only — approvers never see this surface.
  Future<SecurityProbeResult> run(
    SecurityProbeKind kind, {
    int? requestId,
  }) async {
    await UserService(session).requireRole({
      UserRole.admin,
      UserRole.auditor,
    });
    return switch (kind) {
      SecurityProbeKind.expiredCode => _expiredCode(requestId),
      SecurityProbeKind.roleBlock => _roleBlock(),
    };
  }

  /// Recomputes the code from the previous 120-second window and runs it
  /// through the same verification `signRequest` uses. Must be rejected.
  Future<SecurityProbeResult> _expiredCode(int? requestId) async {
    ApprovalRequest? request;
    if (requestId != null) {
      request = await ApprovalRequest.db.findById(session, requestId);
    } else {
      final latest = await ApprovalRequest.db.find(
        session,
        orderBy: (t) => t.id.desc(),
        limit: 1,
      );
      request = latest.firstOrNull;
    }
    if (request == null) {
      return SecurityProbeResult(
        kind: SecurityProbeKind.expiredCode,
        blocked: false,
        headline: 'No approval requests yet',
        detail:
            'Create a request first — the probe needs a per-request '
            'rotating-code secret to test against.',
      );
    }

    final codes = RotatingCodeService(session);
    final current = await codes.current(request);
    final stale = await codes.previousWindowCode(request);
    final accepted = await codes.verify(request.id!, stale);

    return SecurityProbeResult(
      kind: SecurityProbeKind.expiredCode,
      blocked: !accepted,
      headline: accepted
          ? 'PROBE FAILED — a stale code was accepted'
          : 'Expired code rejected (fail closed)',
      detail:
          '"$stale" was the valid code in the previous 120-second window. '
          'The current code is "${current.code}" (expires '
          '${current.expiresAt.toIso8601String()}). The server only accepts '
          'the current window, so verify() returned $accepted — the same '
          'check that guards signing rejects it with '
          '"Invalid or expired room access code."',
    );
  }

  /// Runs the real approver-only role gate against the caller and reports
  /// the exact rejection the server produces. Read-only.
  Future<SecurityProbeResult> _roleBlock() async {
    final users = UserService(session);
    final user = await users.requireUser();
    try {
      await users.requireRole({UserRole.approver});
      return SecurityProbeResult(
        kind: SecurityProbeKind.roleBlock,
        blocked: false,
        headline: 'PROBE FAILED — this role can sign',
        detail: 'Role "${user.role.name}" passed the approver gate.',
      );
    } on QuorumException catch (e) {
      return SecurityProbeResult(
        kind: SecurityProbeKind.roleBlock,
        blocked: true,
        headline: 'Unauthorized role blocked (fail closed)',
        detail:
            'Signed in as ${user.displayName} (${user.role.name}). The '
            'server-side check requireRole({approver}) rejected the call: '
            '"${e.message}". Only approvers may sign requests; admins '
            'create and manage them, auditors only read the audit log.',
      );
    }
  }
}
