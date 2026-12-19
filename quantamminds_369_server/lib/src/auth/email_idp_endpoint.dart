import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
class EmailIdpEndpoint extends EmailOtpIdpBaseEndpoint {
  /// Archived QuorumKey accounts must never get a session, on any login
  /// path. Password login is refused before credentials are checked; OTP
  /// completion is refused after the auth user is resolved.
  Future<void> _assertAccountNotArchived(Session session, String email) async {
    final normalized = email.trim().toLowerCase();
    final candidates = await AppUser.db.find(session);
    final user = candidates
        .where((u) => u.email.toLowerCase() == normalized)
        .firstOrNull;
    if (user?.isArchived ?? false) {
      throw QuorumException(
        message: 'This account has been archived and can no longer sign in.',
      );
    }
  }

  Future<void> _assertAuthUserNotArchived(
    Session session,
    UuidValue authUserId,
  ) async {
    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user?.isArchived ?? false) {
      throw QuorumException(
        message: 'This account has been archived and can no longer sign in.',
      );
    }
  }

  @override
  Future<AuthSuccess> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    await _assertAccountNotArchived(session, email);
    return super.login(session, email: email, password: password);
  }

  @override
  Future<AuthSuccess> finishOtpLogin(
    Session session, {
    required String otpLoginToken,
  }) async {
    final auth = await super.finishOtpLogin(
      session,
      otpLoginToken: otpLoginToken,
    );
    await _assertAuthUserNotArchived(session, auth.authUserId);
    return auth;
  }
}
