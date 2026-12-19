import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';

/// Creates the fixed set of demo accounts. Development run mode only — this
/// endpoint must never create accounts in staging/production.
class SeedEndpoint extends Endpoint {
  static const _demoPassword = 'Demo#QuorumKey2026';

  @override
  bool get requireLogin => false;

  Future<List<AppUser>> seedDemoAccounts(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw QuorumException(
        message: 'Demo seeding is only available in development mode.',
      );
    }

    const demos = [
      _Demo(
        email: 'admin@quorumkey.demo',
        name: 'Alex Admin',
        role: UserRole.admin,
      ),
      _Demo(
        email: 'mara@quorumkey.demo',
        name: 'Mara Voss',
        role: UserRole.approver,
      ),
      _Demo(
        email: 'dev@quorumkey.demo',
        name: 'Dev Okafor',
        role: UserRole.approver,
      ),
      _Demo(
        email: 'sana@quorumkey.demo',
        name: 'Sana Lindqvist',
        role: UserRole.approver,
      ),
      _Demo(
        email: 'otto@quorumkey.demo',
        name: 'Otto Auditor',
        role: UserRole.auditor,
      ),
    ];

    final results = <AppUser>[];
    for (final demo in demos) {
      results.add(await _ensureDemoUser(session, demo));
    }
    return results;
  }

  Future<AppUser> _ensureDemoUser(Session session, _Demo demo) async {
    final existing = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(demo.email),
    );
    if (existing != null) return existing;

    final account = await AuthServices.instance.emailIdp.admin.findAccount(
      session,
      email: demo.email,
    );

    final UuidValue authUserId;
    if (account != null) {
      authUserId = account.authUserId;
    } else {
      final authUser = await AuthServices.instance.authUsers.create(session);
      authUserId = authUser.id;
      await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
        session,
        authUserId: authUserId,
        email: demo.email,
        password: _demoPassword,
      );
      await AuthServices.instance.userProfiles.createUserProfile(
        session,
        authUserId,
        UserProfileData(
          userName: demo.name,
          fullName: demo.name,
          email: demo.email,
        ),
      );
    }

    return AppUser.db.insertRow(
      session,
      AppUser(
        authUserId: authUserId,
        email: demo.email,
        displayName: demo.name,
        role: demo.role,
      ),
    );
  }
}

class _Demo {
  final String email;
  final String name;
  final UserRole role;
  const _Demo({
    required this.email,
    required this.name,
    required this.role,
  });
}
