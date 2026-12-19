import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Rotating room access codes: a fresh 6-character code every 120 seconds,
/// derived server-side from a per-request secret via HMAC-SHA1 (TOTP-style).
/// Old codes fail closed — only the current window is accepted.
class RotatingCodeService {
  RotatingCodeService(this.session);

  final Session session;

  static const window = Duration(seconds: 120);
  static const _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const _domain = 'QuorumKey/room-code/v1';

  /// The code and its expiry for the current window, creating the per-request
  /// secret on first use. Safe to call for display — it never mutates the
  /// window, only the stored expiry.
  Future<({String code, DateTime expiresAt})> current(
    ApprovalRequest request,
  ) async {
    final state = await _state(request);
    final windowIndex = _windowIndex(DateTime.now());
    final expiresAt = _windowEnd(windowIndex);
    if (state.currentWindowExpiresAt != expiresAt) {
      state.currentWindowExpiresAt = expiresAt;
      await RotatingRoomCode.db.updateRow(session, state);
    }
    return (
      code: _codeFor(state.codeSecret, windowIndex),
      expiresAt: expiresAt,
    );
  }

  /// The code that was valid during the previous 120-second window.
  /// Read-only — used by the security probe to prove stale codes fail.
  Future<String> previousWindowCode(ApprovalRequest request) async {
    final state = await _state(request);
    return _codeFor(state.codeSecret, _windowIndex(DateTime.now()) - 1);
  }

  /// Strictly verify a user-supplied code against the current window only.
  /// Returns false for expired, future, or wrong codes (fail closed).
  Future<bool> verify(int requestId, String code) async {
    final request = await ApprovalRequest.db.findById(session, requestId);
    if (request == null) return false;
    final state = await RotatingRoomCode.db.findFirstRow(
      session,
      where: (t) => t.requestId.equals(requestId),
    );
    if (state == null) return false;
    final candidate = _codeFor(state.codeSecret, _windowIndex(DateTime.now()));
    return _constantTimeEquals(candidate, code.trim().toUpperCase());
  }

  Future<RotatingRoomCode> _state(ApprovalRequest request) async {
    final existing = await RotatingRoomCode.db.findFirstRow(
      session,
      where: (t) => t.requestId.equals(request.id!),
    );
    if (existing != null) return existing;
    final random = Random.secure();
    final secretBytes = List<int>.generate(32, (_) => random.nextInt(256));
    return RotatingRoomCode.db.insertRow(
      session,
      RotatingRoomCode(
        requestId: request.id!,
        codeSecret: base64Encode(secretBytes),
        currentWindowExpiresAt: _windowEnd(_windowIndex(DateTime.now())),
      ),
    );
  }

  int _windowIndex(DateTime now) =>
      now.millisecondsSinceEpoch ~/ window.inMilliseconds;

  DateTime _windowEnd(int windowIndex) => DateTime.fromMillisecondsSinceEpoch(
    (windowIndex + 1) * window.inMilliseconds,
  );

  String _codeFor(String secret, int windowIndex) {
    final key = base64Decode(secret);
    final hmac = Hmac(sha1, key);
    final digest = hmac.convert(
      utf8.encode('$_domain:$windowIndex'),
    );
    final bytes = digest.bytes;
    return List.generate(
      6,
      (i) => _alphabet[bytes[i] % _alphabet.length],
    ).join();
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
