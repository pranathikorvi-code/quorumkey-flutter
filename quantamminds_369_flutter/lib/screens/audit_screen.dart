// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';

import '../client.dart';
import '../error_text.dart';
import '../theme.dart';

/// Tamper-evident audit log. Server restricts this to admin and auditor roles.
class AuditScreen extends StatefulWidget {
  const AuditScreen({super.key});

  @override
  State<AuditScreen> createState() => _AuditScreenState();
}

class _AuditScreenState extends State<AuditScreen> {
  List<AuditEntryView>? _entries;
  String? _error;
  bool _verifying = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final entries = await client.quorum.listAudit();
      if (mounted) {
        setState(() {
          _entries = entries;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = errorText(e));
    }
  }

  Future<void> _verify() async {
    setState(() => _verifying = true);
    try {
      final result = await client.quorum.verifyAuditChain();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.valid
                ? 'Audit chain verified — ${result.checked} entries intact.'
                : 'Audit chain broken: ${result.reason ?? 'unknown error'}',
          ),
          backgroundColor: result.valid ? Qk.emerald : Qk.red,
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          SnackBar(content: Text('Verification failed: ${errorText(e)}')),
        );
      }
    } finally {
      if (mounted) setState(() => _verifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Audit log',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: _verifying ? null : _verify,
                icon: _verifying
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.verified_outlined, size: 18),
                label: const Text('Verify integrity'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Hash-linked record of every approval event. Entries are permanent.',
            style: TextStyle(color: Qk.textMuted, fontSize: 13),
          ),
          const SizedBox(height: 20),
          if (_error != null)
            Text(_error!, style: const TextStyle(color: Qk.red))
          else if (_entries == null)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(40),
                child: CircularProgressIndicator(),
              ),
            )
          else if (_entries!.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    'No audit entries yet.',
                    style: TextStyle(color: Qk.textMuted),
                  ),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < _entries!.length; i++) ...[
                    _AuditRow(entry: _entries![i]),
                    if (i < _entries!.length - 1)
                      const Divider(height: 1, indent: 16, endIndent: 16),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AuditRow extends StatelessWidget {
  final AuditEntryView entry;
  const _AuditRow({required this.entry});

  /// Truncates [value] to at most [length] chars. Short values like the
  /// "GENESIS" prev-hash of the first entry are returned whole instead of
  /// throwing a RangeError.
  static String _shorten(String value, int length) =>
      value.length <= length ? value : value.substring(0, length);

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (entry.action) {
      'request_created' => (Icons.add_circle_outline, Qk.blue),
      'signature_added' => (Icons.draw, Qk.teal),
      'signatures_complete' => (Icons.draw, Qk.amberBright),
      'motion_confirmed' => (Icons.vibration, Qk.amberBright),
      'quorum_reached' => (Icons.verified, Qk.emerald),
      'request_rejected' => (Icons.cancel_outlined, Qk.red),
      'request_expired' => (Icons.timer_off_outlined, Qk.amberBright),
      'request_cancelled' => (Icons.block, Qk.textMuted),
      'request_archived' => (Icons.archive_outlined, Qk.textMuted),
      'access_denied' => (Icons.lock_outline, Qk.red),
      'account_deleted' => (Icons.person_off_outlined, Qk.red),
      _ => (Icons.circle_outlined, Qk.textMuted),
    };
    final time = entry.createdAt.toLocal();
    final timeLabel =
        '${time.year}-${time.month.toString().padLeft(2, '0')}-'
        '${time.day.toString().padLeft(2, '0')} '
        '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}:'
        '${time.second.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.action,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (entry.details != null)
                  Text(
                    entry.details!,
                    style: const TextStyle(
                      color: Qk.textMuted,
                      fontSize: 12,
                    ),
                  ),
                const SizedBox(height: 4),
                Text(
                  'hash ${_shorten(entry.hash, 16)}… · prev ${_shorten(entry.prevHash, 12)}… · $timeLabel',
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 10,
                    color: Qk.textFaint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
