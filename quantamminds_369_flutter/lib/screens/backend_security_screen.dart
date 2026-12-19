// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';

import '../client.dart';
import '../error_text.dart';
import '../theme.dart';

/// Read-only "Backend & Security" view for admins and auditors. Shows the
/// request path from Flutter to PostgreSQL, what the wire contract exposes
/// versus what stays server-side, and runs live fail-closed probes.
class BackendSecurityScreen extends StatefulWidget {
  const BackendSecurityScreen({super.key});

  @override
  State<BackendSecurityScreen> createState() => _BackendSecurityScreenState();
}

class _BackendSecurityScreenState extends State<BackendSecurityScreen> {
  SecurityProbeResult? _expiredResult;
  SecurityProbeResult? _roleResult;
  bool _probingExpired = false;
  bool _probingRole = false;
  String? _probeError;

  Future<void> _runProbe(SecurityProbeKind kind) async {
    setState(() {
      _probeError = null;
      if (kind == SecurityProbeKind.expiredCode) {
        _probingExpired = true;
      } else {
        _probingRole = true;
      }
    });
    try {
      final result = await client.quorum.runSecurityProbe(kind: kind);
      if (!mounted) return;
      setState(() {
        if (kind == SecurityProbeKind.expiredCode) {
          _expiredResult = result;
          _probingExpired = false;
        } else {
          _roleResult = result;
          _probingRole = false;
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _probeError = errorText(e);
        _probingExpired = false;
        _probingRole = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.of(context).size.width < 640;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Backend & security',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        const Text(
          'How QuorumKey keeps approvals honest — read-only view.',
          style: TextStyle(color: Qk.textMuted),
        ),
        const SizedBox(height: 24),
        _sectionTitle('Request path'),
        const SizedBox(height: 12),
        _FlowDiagram(narrow: narrow),
        const SizedBox(height: 28),
        _sectionTitle('What crosses the wire'),
        const SizedBox(height: 12),
        _ComparisonCard(narrow: narrow),
        const SizedBox(height: 28),
        _sectionTitle('Test security (fail-closed)'),
        const SizedBox(height: 4),
        const Text(
          'Live probes against the running server. They verify real rules '
          'and never change any request state.',
          style: TextStyle(color: Qk.textMuted, fontSize: 12),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.tonalIcon(
              onPressed: _probingExpired
                  ? null
                  : () => _runProbe(SecurityProbeKind.expiredCode),
              icon: _probingExpired
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.timer_off_outlined, size: 18),
              label: const Text('Simulate expired code'),
            ),
            FilledButton.tonalIcon(
              onPressed: _probingRole
                  ? null
                  : () => _runProbe(SecurityProbeKind.roleBlock),
              icon: _probingRole
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.block_outlined, size: 18),
              label: const Text('Simulate role block'),
            ),
          ],
        ),
        if (_probeError != null) ...[
          const SizedBox(height: 12),
          Text(
            _probeError!,
            style: const TextStyle(color: Qk.red, fontSize: 13),
          ),
        ],
        if (_expiredResult != null) ...[
          const SizedBox(height: 12),
          _ProbeResultCard(result: _expiredResult!),
        ],
        if (_roleResult != null) ...[
          const SizedBox(height: 12),
          _ProbeResultCard(result: _roleResult!),
        ],
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _sectionTitle(String text) => Text(
    text,
    style: Theme.of(
      context,
    ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
  );
}

class _FlowDiagram extends StatelessWidget {
  final bool narrow;
  const _FlowDiagram({required this.narrow});

  static const _layers = [
    _Layer(
      icon: Icons.smartphone_outlined,
      title: 'Flutter Client',
      detail: 'Role screens, forms, live room, signing UI',
    ),
    _Layer(
      icon: Icons.sync_alt,
      title: 'Typed Client Contract',
      detail: 'Generated client + protocol models only',
    ),
    _Layer(
      icon: Icons.dns_outlined,
      title: 'Serverpod Services',
      detail:
          'ApprovalService · AuditService\n'
          'RotatingCodeService · EvidenceService',
    ),
    _Layer(
      icon: Icons.storage_outlined,
      title: 'PostgreSQL',
      detail: 'Requests, seats, keys, files,\nhash-chained audit log',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (narrow) {
      return Column(
        children: [
          for (var i = 0; i < _layers.length; i++) ...[
            if (i > 0)
              const Icon(Icons.arrow_downward, color: Qk.teal, size: 20),
            _layerCard(_layers[i]),
          ],
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _layers.length; i++) ...[
          if (i > 0)
            const Padding(
              padding: EdgeInsets.only(top: 28),
              child: Icon(Icons.arrow_forward, color: Qk.teal, size: 22),
            ),
          Expanded(child: _layerCard(_layers[i])),
        ],
      ],
    );
  }

  Widget _layerCard(_Layer layer) => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(layer.icon, color: Qk.teal, size: 22),
          const SizedBox(height: 10),
          Text(
            layer.title,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 6),
          Text(
            layer.detail,
            style: const TextStyle(
              color: Qk.textMuted,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    ),
  );
}

class _Layer {
  final IconData icon;
  final String title;
  final String detail;
  const _Layer({
    required this.icon,
    required this.title,
    required this.detail,
  });
}

class _ComparisonCard extends StatelessWidget {
  final bool narrow;
  const _ComparisonCard({required this.narrow});

  static const _received = [
    'ProfileView — name, role, email',
    'RoomState — room code, request hash, motion nonce',
    'AuditEntryView — actor name, action, timestamp, hashes',
    'RequestSummary — title, bank group, signature counts',
    'EvidenceFile metadata — name, size, SHA-256 hash',
  ];

  static const _hidden = [
    'Password hashes (auth module)',
    'RotatingRoomCode.codeSecret — serverOnly, never serialized',
    'Ed25519 private keys — stay on the device, never sent',
    'Raw DB rows, storage paths, internal authUserIds',
    'Other users’ data — every query is scoped to the session',
  ];

  @override
  Widget build(BuildContext context) {
    final received = _compareColumn(
      'What the app receives',
      'Sanitized DTOs',
      _received,
      Qk.teal,
    );
    final hidden = _compareColumn(
      'Hidden on the server',
      'Never leaves the backend',
      _hidden,
      Qk.red,
    );
    if (narrow) {
      return Column(
        children: [received, const SizedBox(height: 12), hidden],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: received),
        const SizedBox(width: 12),
        Expanded(child: hidden),
      ],
    );
  }

  Widget _compareColumn(
    String title,
    String subtitle,
    List<String> items,
    Color accent,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  title.startsWith('What')
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: accent,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Padding(
              padding: const EdgeInsets.only(left: 26),
              child: Text(
                subtitle,
                style: const TextStyle(color: Qk.textFaint, fontSize: 11),
              ),
            ),
            const SizedBox(height: 12),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8, left: 26),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('•', style: TextStyle(color: accent, fontSize: 13)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          color: Qk.textMuted,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProbeResultCard extends StatelessWidget {
  final SecurityProbeResult result;
  const _ProbeResultCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final color = result.blocked ? Qk.emerald : Qk.red;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  result.blocked
                      ? Icons.verified_user_outlined
                      : Icons.error_outline,
                  color: color,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    result.headline,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: color,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              result.detail,
              style: const TextStyle(
                color: Qk.textMuted,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
