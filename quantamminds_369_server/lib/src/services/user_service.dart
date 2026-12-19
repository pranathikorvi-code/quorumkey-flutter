import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'audit_service.dart';

/// Resolves the caller's QuorumKey profile from the authenticated session and
/// enforces role rules. Never trusts a client-supplied user id.
class UserService {
  UserService(this.session);

  final Session session;

  /// The caller's auth user id, or throws when signed out.
  UuidValue authUserId() {
    final id = session.authenticated?.authUserId;
    if (id == null) {
      throw QuorumException(message: 'Not authenticated.');
    }
    return id;
  }

  /// The caller's AppUser row, or throws when they have no QuorumKey role
  /// or their account is archived (fail-closed).
  Future<AppUser> requireUser() async {
    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId()),
    );
    if (user == null) {
      throw QuorumException(message: 'No QuorumKey role assigned.');
    }
    if (user.isArchived) {
      throw QuorumException(
        message: 'This account has been archived and can no longer sign in.',
      );
    }
    return user;
  }

  /// [requireUser] plus a role check (fail-closed).
  Future<AppUser> requireRole(Set<UserRole> roles) async {
    final user = await requireUser();
    if (!roles.contains(user.role)) {
      throw QuorumException(
        message: 'Your role (${user.role.name}) is not allowed here.',
      );
    }
    return user;
  }

  /// The caller's profile as a sanitized DTO (no internal ids).
  Future<ProfileView?> profile() async {
    final authId = session.authenticated?.authUserId;
    if (authId == null) return null;
    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authId),
    );
    if (user == null) return null;
    if (user.isArchived) {
      throw QuorumException(
        message: 'This account has been archived and can no longer sign in.',
      );
    }
    return ProfileView(
      email: user.email,
      displayName: user.displayName,
      role: user.role,
    );
  }

  /// Admin: sanitized list of all QuorumKey accounts for the team-access
  /// view (no internal ids).
  Future<List<UserDirectoryEntry>> listDirectory() async {
    await requireRole({UserRole.admin});
    final users = await AppUser.db.find(session);
    return [
      for (final u in users)
        UserDirectoryEntry(
          email: u.email,
          displayName: u.displayName,
          role: u.role,
          isArchived: u.isArchived,
        ),
    ];
  }

  /// Admin: archive or restore an account by email. Archived accounts can
  /// no longer sign in and any live session loses access on its next call.
  /// The caller cannot archive their own account.
  Future<void> setArchived(String email, bool archived) async {
    final admin = await requireRole({UserRole.admin});
    final normalized = email.trim().toLowerCase();
    final candidates = await AppUser.db.find(session);
    final user = candidates
        .where((u) => u.email.toLowerCase() == normalized)
        .firstOrNull;
    if (user == null) {
      throw QuorumException(message: 'No account found for $normalized.');
    }
    if (user.authUserId == admin.authUserId) {
      throw QuorumException(message: 'You cannot archive your own account.');
    }
    if (user.isArchived == archived) return;
    user.isArchived = archived;
    await AppUser.db.updateRow(session, user);
    await AuditService(session).append(
      requestId: null,
      authUserId: admin.authUserId,
      action: archived ? 'user_archived' : 'user_restored',
      details:
          '${user.displayName} (${user.email}) '
          '${archived ? 'archived' : 'restored'} by ${admin.displayName}',
    );
  }

  /// Delete the caller's account and all of their QuorumKey data in one
  /// step. Pending requests they created or were seated on are cancelled
  /// first; audit entries are kept (they hold only a user id).
  Future<void> deleteMyAccount() async {
    final authId = authUserId();
    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authId),
    );
    if (user == null) {
      throw QuorumException(message: 'No QuorumKey account to delete.');
    }

    final mySeats = await RequestApprover.db.find(
      session,
      where: (t) => t.authUserId.equals(authId),
    );
    final created = await ApprovalRequest.db.find(
      session,
      where: (t) => t.requestedByAuthUserId.equals(authId),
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
      await AuditService(session).append(
        requestId: id,
        authUserId: authId,
        action: 'request_cancelled',
        details:
            '"${request.title}" cancelled — ${user.displayName} deleted their account',
      );
    }

    await RequestApprover.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(authId),
    );
    for (final request in created) {
      await RequestApprover.db.deleteWhere(
        session,
        where: (t) => t.requestId.equals(request.id!),
      );
      // Remove the request's evidence rows, stored files, and rotating-code
      // state so nothing is orphaned when the request row is deleted.
      final files = await EvidenceFile.db.find(
        session,
        where: (t) => t.requestId.equals(request.id!),
      );
      for (final file in files) {
        try {
          await session.storage.deleteFile(
            storageId: 'private',
            path: file.storagePath,
          );
        } catch (_) {}
      }
      await EvidenceFile.db.deleteWhere(
        session,
        where: (t) => t.requestId.equals(request.id!),
      );
      await RotatingRoomCode.db.deleteWhere(
        session,
        where: (t) => t.requestId.equals(request.id!),
      );
      if (request.evidencePath != null) {
        try {
          await session.storage.deleteFile(
            storageId: 'private',
            path: request.evidencePath!,
          );
        } catch (_) {}
      }
      await ApprovalRequest.db.deleteRow(session, request);
    }
    await SigningKey.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(authId),
    );
    await AppUser.db.deleteRow(session, user);
    await AuthServices.instance.authUsers.delete(
      session,
      authUserId: authId,
    );
    await AuditService(session).append(
      requestId: null,
      authUserId: authId,
      action: 'account_deleted',
      details: '${user.displayName} deleted their account',
    );
  }
}
