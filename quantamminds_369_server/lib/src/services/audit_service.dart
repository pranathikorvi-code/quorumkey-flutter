import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'user_service.dart';

/// The tamper-evident audit log: hash-chained append, sanitized reads, and
/// chain verification. Only Admin and Auditor roles may read it.
class AuditService {
  AuditService(this.session);

  final Session session;

  /// Append a hash-linked entry. [authUserId] is an internal id and is never
  /// sent to clients.
  Future<void> append({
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

  /// Admin/Auditor: newest-first sanitized entries (actor shown by name).
  Future<List<AuditEntryView>> list() async {
    await UserService(session).requireRole({
      UserRole.admin,
      UserRole.auditor,
    });
    final entries = await AuditEntry.db.find(
      session,
      orderBy: (t) => t.id.desc(),
      limit: 100,
    );
    final names = await _actorNames(entries);
    return [
      for (final e in entries)
        AuditEntryView(
          id: e.id!,
          requestId: e.requestId,
          actorName: names[e.authUserId] ?? 'system',
          action: e.action,
          details: e.details,
          hash: e.hash,
          prevHash: e.prevHash,
          createdAt: e.createdAt,
        ),
    ];
  }

  /// Admin/Auditor: recompute the hash chain over every audit entry.
  Future<AuditChainResult> verify() async {
    await UserService(session).requireRole({
      UserRole.admin,
      UserRole.auditor,
    });
    final entries = await AuditEntry.db.find(
      session,
      orderBy: (t) => t.id.asc(),
    );

    var expectedPrev = 'GENESIS';
    for (var i = 0; i < entries.length; i++) {
      final entry = entries[i];
      if (entry.prevHash != expectedPrev) {
        return AuditChainResult(
          valid: false,
          checked: i,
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
          checked: i,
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

  Future<Map<UuidValue, String>> _actorNames(List<AuditEntry> entries) async {
    final ids = {
      for (final e in entries)
        if (e.authUserId != null) e.authUserId!,
    };
    if (ids.isEmpty) return const {};
    final users = await AppUser.db.find(session);
    return {
      for (final u in users)
        if (ids.contains(u.authUserId)) u.authUserId: u.displayName,
    };
  }
}
