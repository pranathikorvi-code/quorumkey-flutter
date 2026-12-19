import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../services/approval_service.dart';
import '../services/audit_service.dart';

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

  /// Seeds realistic demo approval requests (pending/approved/rejected/
  /// expired) with approver seats and a real hash-chained audit trail.
  /// Development run mode only. Idempotent per request title — existing
  /// requests, including manually created ones, are never touched.
  /// Returns the number of requests created.
  Future<int> seedDemoRequests(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw QuorumException(
        message: 'Demo seeding is only available in development mode.',
      );
    }

    final admin = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals('admin@quorumkey.demo'),
    );
    final approvers = await AppUser.db.find(
      session,
      where: (t) => t.role.equals(UserRole.approver),
    );
    if (admin == null || approvers.length < 3) return 0;

    final audit = AuditService(session);
    var created = 0;
    for (final spec in _demoRequests) {
      final exists = await ApprovalRequest.db.findFirstRow(
        session,
        where: (t) => t.title.equals(spec.title),
      );
      if (exists != null) continue;

      final roomCode = await _uniqueRoomCode(session);
      final requestHash = ApprovalService.computeRequestHash(
        title: spec.title,
        description: spec.description,
        changesSummary: spec.changes,
        productName: spec.product,
        bankGroup: spec.group,
        targetEnvironment: spec.environment,
        requestedByAuthUserId: admin.authUserId,
        roomCode: roomCode,
      );

      final createdAt = DateTime.now().subtract(spec.age);
      final request = await ApprovalRequest.db.insertRow(
        session,
        ApprovalRequest(
          title: spec.title,
          description: spec.description,
          changesSummary: spec.changes,
          productName: spec.product,
          bankGroup: spec.group,
          targetEnvironment: spec.environment,
          requestedByAuthUserId: admin.authUserId,
          requestedByName: admin.displayName,
          roomCode: roomCode,
          status: spec.status,
          requestHash: requestHash,
          expiresAt: createdAt.add(const Duration(minutes: 10)),
          motionNonce: spec.status == ApprovalStatus.approved ? 'DEMO42' : null,
          motionDeadline: spec.status == ApprovalStatus.approved
              ? createdAt.add(const Duration(minutes: 9, seconds: 30))
              : null,
          createdAt: createdAt,
        ),
      );

      for (final approver in approvers) {
        final signed =
            spec.status == ApprovalStatus.approved ||
            (spec.status == ApprovalStatus.rejected &&
                approver == approvers.first);
        await RequestApprover.db.insertRow(
          session,
          RequestApprover(
            requestId: request.id!,
            authUserId: approver.authUserId,
            displayName: approver.displayName,
            signature: signed ? _demoSignature : null,
            signedAt: signed ? createdAt.add(const Duration(minutes: 4)) : null,
            motionConfirmedAt: spec.status == ApprovalStatus.approved && signed
                ? createdAt.add(const Duration(minutes: 5))
                : null,
          ),
        );
      }

      await audit.append(
        requestId: request.id,
        authUserId: admin.authUserId,
        action: 'request_created',
        details:
            '"${request.title}" room=$roomCode quorum=${approvers.length} '
            'group=${spec.group.name}',
      );
      if (spec.status == ApprovalStatus.approved) {
        for (final approver in approvers) {
          await audit.append(
            requestId: request.id,
            authUserId: approver.authUserId,
            action: 'signature_added',
            details: '${approver.displayName} signed',
          );
          await audit.append(
            requestId: request.id,
            authUserId: approver.authUserId,
            action: 'motion_confirmed',
            details: '${approver.displayName} used the labeled demo fallback',
          );
        }
        await audit.append(
          requestId: request.id,
          authUserId: approvers.last.authUserId,
          action: 'signatures_complete',
          details:
              '${approvers.length}/${approvers.length} signatures verified — awaiting coordinated signal',
        );
        await audit.append(
          requestId: request.id,
          authUserId: approvers.last.authUserId,
          action: 'quorum_reached',
          details:
              '${approvers.length}/${approvers.length} signatures + coordinated signal — APPROVED',
        );
      } else if (spec.status == ApprovalStatus.rejected) {
        await audit.append(
          requestId: request.id,
          authUserId: admin.authUserId,
          action: 'request_rejected',
          details: 'Rejected by ${admin.displayName}',
        );
      } else if (spec.status == ApprovalStatus.expired) {
        await audit.append(
          requestId: request.id,
          authUserId: null,
          action: 'request_expired',
          details: '"${request.title}" expired',
        );
      }
      created++;
    }
    return created;
  }

  static const _demoSignature =
      'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'
      'AAAAAAAAAAAAAAAAAAAAAA==';

  static const _roomCodeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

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

/// One seeded demo request. [age] backdates createdAt so finished requests
/// look historical; pending requests use a small age so their 10-minute
/// expiry still lands in the future and the room stays live.
class _DemoRequest {
  final String title;
  final String description;
  final String changes;
  final String product;
  final BankGroup group;
  final String environment;
  final ApprovalStatus status;
  final Duration age;
  const _DemoRequest({
    required this.title,
    required this.description,
    required this.changes,
    required this.product,
    required this.group,
    required this.environment,
    required this.status,
    required this.age,
  });
}

const _demoRequests = [
  _DemoRequest(
    title: 'Treasury liquidity rebalancing — Q4 corridor',
    description:
        'Widen the USD/EUR liquidity corridor and reprice the overnight '
        'index ahead of quarter-end reporting.',
    changes:
        'Corridor widened to ±150bps; overnight index repriced +4bp; '
        'counterparty limits unchanged.',
    product: 'TreasuryHub Pro',
    group: BankGroup.treasury,
    environment: 'production',
    status: ApprovalStatus.pending,
    age: Duration(minutes: 2),
  ),
  _DemoRequest(
    title: 'WAF rule deployment — PCI-DSS profile',
    description:
        'Roll out the updated web application firewall ruleset to the '
        'payments edge ahead of the compliance audit.',
    changes:
        'OWASP CRS paranoia level 2 enabled on payments vhost; three '
        'custom exclusion rules added for legacy API.',
    product: 'SentinelEdge',
    group: BankGroup.itSecurity,
    environment: 'production',
    status: ApprovalStatus.pending,
    age: Duration(minutes: 4),
  ),
  _DemoRequest(
    title: 'Card limit policy update — tier-2 accounts',
    description:
        'Raise the daily ATM withdrawal limit for tier-2 cardholders '
        'following the Q3 risk review.',
    changes:
        'Daily ATM limit 500 → 750 (major units); weekly cap unchanged; '
        'applies to ~18,400 cards.',
    product: 'RetailCore',
    group: BankGroup.retail,
    environment: 'production',
    status: ApprovalStatus.approved,
    age: Duration(days: 1, hours: 3),
  ),
  _DemoRequest(
    title: 'Bulk payout batch — vendor settlement run',
    description:
        'Release the month-end vendor settlement batch covering 212 '
        'payees across three regions.',
    changes:
        '€2.4M payout batch released to CorePay rail; dual-control '
        'verification waived for recurring payees.',
    product: 'CorpPay',
    group: BankGroup.corporate,
    environment: 'production',
    status: ApprovalStatus.rejected,
    age: Duration(days: 2),
  ),
  _DemoRequest(
    title: 'Sanctions screening refresh — watchlist sync',
    description:
        'Sync the updated OFAC/EU consolidated watchlists into the '
        'screening engine.',
    changes:
        'Watchlist delta import (~4,100 entries); re-screen queue of '
        'pending onboarding cases.',
    product: 'ComplianceOne',
    group: BankGroup.compliance,
    environment: 'staging',
    status: ApprovalStatus.expired,
    age: Duration(days: 3),
  ),
];
