// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../bank_group.dart';
import '../client.dart';
import '../error_text.dart';
import '../services/motion_service.dart';
import '../services/signing_service.dart';
import '../theme.dart';

/// Live approval room. Polls the server for room state and lets an assigned
/// approver review, sign locally, and submit the signature for verification.
class RoomScreen extends StatefulWidget {
  /// Either an initial room state (from joinRoom/getRoom) or a request id.
  final RoomState? initial;
  final int? requestId;

  const RoomScreen({super.key, this.initial, this.requestId})
    : assert(initial != null || requestId != null);

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  RoomState? _state;
  Timer? _poll;
  Timer? _ticker;
  final _accessCodeCtrl = TextEditingController();
  ShakeDetector? _shake;
  StreamSubscription<bool>? _shakeSub;
  bool _signing = false;
  bool _motionSending = false;
  bool _initialLoadFailed = false;
  bool _offline = false;
  String? _actionError;

  int get _requestId => _state?.requestId ?? widget.requestId!;

  @override
  void initState() {
    super.initState();
    _state = widget.initial;
    _refresh();
    _poll = Timer.periodic(const Duration(seconds: 2), (_) => _refresh());
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    _ticker?.cancel();
    _accessCodeCtrl.dispose();
    _shakeSub?.cancel();
    _shake?.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final state = await client.quorum.getRoom(_requestId);
      if (mounted) {
        setState(() {
          _state = state;
          _actionError = null;
          _initialLoadFailed = false;
          _offline = false;
        });
        _syncMotionListener(state);
      }
    } catch (e) {
      if (mounted && _state == null) {
        setState(() => _initialLoadFailed = true);
      } else if (mounted) {
        setState(() => _offline = true);
      }
      debugPrint('Room poll failed: $e');
    }
  }

  /// Start/stop the accelerometer listener depending on whether this device
  /// still owes the coordinated signal.
  void _syncMotionListener(RoomState state) {
    if (state.canSubmitMotion && _shake == null) {
      final detector = ShakeDetector();
      _shake = detector;
      detector.start();
      _shakeSub = detector.shakes.listen((_) {
        _submitMotion(demoFallback: false);
      });
    } else if (!state.canSubmitMotion && _shake != null) {
      _shakeSub?.cancel();
      _shakeSub = null;
      _shake?.dispose();
      _shake = null;
    }
  }

  Future<void> _submitMotion({required bool demoFallback}) async {
    final state = _state;
    final nonce = state?.motionNonce;
    if (state == null || nonce == null || _motionSending) return;
    setState(() {
      _motionSending = true;
      _actionError = null;
    });
    try {
      final newState = await client.quorum.submitMotion(
        requestId: state.requestId,
        nonce: nonce,
        demoFallback: demoFallback,
      );
      if (mounted) setState(() => _state = newState);
    } catch (e) {
      if (mounted) {
        setState(() => _actionError = errorText(e));
        _refresh();
      }
    } finally {
      if (mounted) setState(() => _motionSending = false);
    }
  }

  String get _userKey => client.auth.authInfo?.authUserId.uuid ?? 'anonymous';

  Future<void> _sign() async {
    final state = _state;
    if (state == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Qk.card,
        title: const Text('Confirm signature'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This creates a real Ed25519 signature over this exact request '
              'with a key stored only on this device. The server will verify '
              'it before counting your approval.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _accessCodeCtrl,
              textCapitalization: TextCapitalization.characters,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'Current room access code',
                hintText: '6 characters',
                counterText: '',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sign'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final accessCode = _accessCodeCtrl.text.trim().toUpperCase();
    _accessCodeCtrl.clear();
    if (accessCode.length != 6) {
      setState(() => _actionError = 'Enter the 6-character access code.');
      return;
    }

    setState(() {
      _signing = true;
      _actionError = null;
    });
    try {
      final key = await signingService.ensureKey(_userKey);
      final signature = await signingService.signApproval(
        userKey: _userKey,
        requestId: state.requestId,
        requestHash: state.requestHash,
      );
      final newState = await client.quorum.signRequest(
        requestId: state.requestId,
        keyId: key.keyId,
        signature: signature,
        accessCode: accessCode,
      );
      if (mounted) setState(() => _state = newState);
    } catch (e) {
      if (mounted) setState(() => _actionError = errorText(e));
    } finally {
      if (mounted) setState(() => _signing = false);
    }
  }

  Future<void> _reject() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Qk.card,
        title: const Text('Reject this request?'),
        content: const Text(
          'The request will be closed and recorded in the audit log.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Qk.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      final newState = await client.quorum.rejectRequest(_requestId);
      if (mounted) setState(() => _state = newState);
    } catch (e) {
      if (mounted) setState(() => _actionError = errorText(e));
    }
  }

  Future<void> _downloadEvidence() async {
    final state = _state;
    if (state == null) return;
    try {
      final url = await client.quorum.getEvidenceDownload(state.requestId);
      await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
    } catch (e) {
      if (mounted) setState(() => _actionError = errorText(e));
    }
  }

  Future<void> _archive() async {
    final state = _state;
    if (state == null) return;
    final pending = state.status == ApprovalStatus.pending;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Qk.card,
        title: const Text('Archive this request?'),
        content: Text(
          pending
              ? 'The live room closes immediately. The audit log keeps the '
                    'full record.'
              : 'The request is archived. The audit log keeps the full record.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Archive'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      final newState = await client.quorum.archiveRequest(_requestId);
      if (mounted) setState(() => _state = newState);
    } catch (e) {
      if (mounted) setState(() => _actionError = errorText(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    if (state == null) {
      if (_initialLoadFailed) {
        return Scaffold(
          appBar: AppBar(title: const Text('Approval room')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.cloud_off_outlined,
                    color: Qk.textMuted,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Could not load this room.\nCheck the room code or your connection.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Qk.textMuted),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton.tonal(
                        key: const ValueKey('btn-room-retry'),
                        onPressed: () {
                          setState(() => _initialLoadFailed = false);
                          _refresh();
                        },
                        child: const Text('Retry'),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        child: const Text('Go back'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final pending = state.status == ApprovalStatus.pending;
    final canReject =
        pending && (state.currentUserRole == UserRole.admin || state.canSign);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          state.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy, size: 18),
            tooltip: 'Copy room code',
            onPressed: () {
              Clipboard.setData(ClipboardData(text: state.roomCode));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Room code copied')),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (_offline)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.cloud_off_outlined,
                      color: Qk.amberBright,
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Connection lost — retrying…',
                        style: TextStyle(color: Qk.amberBright, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            _StatusBanner(state: state),
            const SizedBox(height: 16),
            _RequestCard(state: state),
            if (pending) ...[
              const SizedBox(height: 16),
              _AccessCodeCard(state: state),
            ],
            if (state.evidenceName != null) ...[
              const SizedBox(height: 16),
              _EvidenceCard(
                fileName: state.evidenceName!,
                onDownload: _downloadEvidence,
              ),
            ],
            const SizedBox(height: 16),
            _QuorumRail(state: state),
            if (pending && state.motionNonce != null) ...[
              const SizedBox(height: 16),
              _MotionCard(
                state: state,
                sending: _motionSending,
                onFallback: () => _submitMotion(demoFallback: true),
              ),
            ],
            const SizedBox(height: 16),
            if (_actionError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  _actionError!,
                  style: const TextStyle(color: Qk.red, fontSize: 13),
                ),
              ),
            if (pending) ...[
              if (state.canSign)
                FilledButton.icon(
                  key: const ValueKey('btn-sign'),
                  onPressed: _signing ? null : _sign,
                  icon: _signing
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color(0xFF06231F),
                          ),
                        )
                      : const Icon(Icons.draw, size: 18),
                  label: const Text('Review & sign this request'),
                )
              else if (state.currentUserRole == UserRole.approver)
                Builder(
                  builder: (context) {
                    final mySeat = state.approvers
                        .where((a) => a.isCurrentUser)
                        .firstOrNull;
                    final message = mySeat == null
                        ? 'You are not an assigned approver on this request. '
                              'Only the seated approvers can sign — contact '
                              'the requestor if you believe this is a mistake.'
                        : mySeat.signed
                        ? 'You already signed this request — waiting for the '
                              'remaining approvers.'
                        : 'Waiting for your turn — this room is live. '
                              'Pull to refresh if your seat does not appear.';
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          message,
                          style: const TextStyle(color: Qk.textMuted),
                        ),
                      ),
                    );
                  },
                )
              else if (state.currentUserRole == UserRole.admin)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'You are the requestor. Approvers sign from their own '
                      'accounts — watch the quorum rail update live.',
                      style: TextStyle(color: Qk.textMuted),
                    ),
                  ),
                ),
              if (canReject) ...[
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _reject,
                  icon: const Icon(Icons.close, size: 18),
                  label: const Text('Reject request'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Qk.red,
                    side: const BorderSide(color: Qk.red),
                  ),
                ),
              ],
            ],
            if (state.currentUserRole == UserRole.admin &&
                state.status != ApprovalStatus.archived) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                key: const ValueKey('btn-archive-request'),
                onPressed: _archive,
                icon: const Icon(Icons.archive_outlined, size: 18),
                label: const Text('Archive request'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Qk.textMuted,
                  side: const BorderSide(color: Qk.border),
                ),
              ),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  final RoomState state;
  const _StatusBanner({required this.state});

  @override
  Widget build(BuildContext context) {
    final (icon, color, label) = switch (state.status) {
      ApprovalStatus.pending => (
        Icons.hourglass_top,
        Qk.amberBright,
        state.motionNonce != null
            ? 'Signatures complete — awaiting coordinated signal'
            : 'Awaiting signatures — ${state.signedCount}/${state.quorumRequired}',
      ),
      ApprovalStatus.approved => (
        Icons.verified,
        Qk.emerald,
        'Approved — quorum verified by the server',
      ),
      ApprovalStatus.rejected => (
        Icons.cancel_outlined,
        Qk.red,
        'Rejected',
      ),
      ApprovalStatus.expired => (
        Icons.timer_off_outlined,
        Qk.textMuted,
        'Expired — quorum was not reached in time',
      ),
      ApprovalStatus.cancelled => (
        Icons.block,
        Qk.textMuted,
        'Cancelled',
      ),
      ApprovalStatus.archived => (
        Icons.archive_outlined,
        Qk.textMuted,
        'Archived — closed by an admin',
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          if (state.status == ApprovalStatus.pending)
            _ExpiryLabel(expiresAt: state.expiresAt),
        ],
      ),
    );
  }
}

class _ExpiryLabel extends StatelessWidget {
  final DateTime expiresAt;
  const _ExpiryLabel({required this.expiresAt});

  @override
  Widget build(BuildContext context) {
    final remaining = expiresAt.difference(DateTime.now());
    final label = remaining.isNegative
        ? 'expired'
        : '${remaining.inMinutes}m ${remaining.inSeconds % 60}s left';
    return Text(
      label,
      style: const TextStyle(color: Qk.textMuted, fontSize: 12),
    );
  }
}

/// Live rotating access code with its countdown. The code changes every
/// 120 seconds; signing requires the current one.
class _AccessCodeCard extends StatelessWidget {
  final RoomState state;
  const _AccessCodeCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final code = state.accessCode;
    final expiresAt = state.accessCodeExpiresAt;
    // Only the requestor receives the live code — approvers are told it
    // out-of-band, so their card explains where to get it instead.
    if (code == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              const Icon(Icons.pin_outlined, color: Qk.textMuted, size: 20),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Room access code',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'rotates every 2 minutes — ask the requestor for the '
                      'current code to sign',
                      style: TextStyle(color: Qk.textMuted, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    final remaining = expiresAt == null
        ? Duration.zero
        : expiresAt.difference(DateTime.now());
    final seconds = remaining.isNegative ? 0 : remaining.inSeconds;
    final mm = (seconds ~/ 60).toString().padLeft(2, '0');
    final ss = (seconds % 60).toString().padLeft(2, '0');

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            const Icon(Icons.pin_outlined, color: Qk.teal, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Room access code',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                  Text(
                    'rotates every 2 minutes — required to sign',
                    style: const TextStyle(
                      color: Qk.textMuted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              code,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 3,
                color: Qk.teal,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '$mm:$ss',
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                color: Qk.amberBright,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  final RoomState state;
  const _RequestCard({required this.state});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Qk.blue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Qk.blue.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    bankGroupLabel(state.bankGroup).toUpperCase(),
                    style: const TextStyle(
                      color: Qk.blue,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    '${state.productName.isEmpty ? '' : '${state.productName} · '}'
                    '${state.targetEnvironment} · '
                    'requested by ${state.requestedByName}',
                    style: const TextStyle(color: Qk.textMuted, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              state.description,
              style: const TextStyle(color: Qk.textMuted, height: 1.5),
            ),
            if (state.changesSummary.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Exact changes',
                style: TextStyle(
                  color: Qk.textFaint,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                state.changesSummary,
                style: const TextStyle(color: Qk.text, height: 1.5),
              ),
            ],
            const SizedBox(height: 14),
            const Text(
              'Request hash (signed payload)',
              style: TextStyle(color: Qk.textFaint, fontSize: 11),
            ),
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Qk.bg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Qk.border),
              ),
              child: SelectableText(
                state.requestHash,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Qk.teal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EvidenceCard extends StatelessWidget {
  final String fileName;
  final VoidCallback onDownload;

  const _EvidenceCard({required this.fileName, required this.onDownload});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.attach_file, color: Qk.teal, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Evidence attached',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  Text(
                    fileName,
                    style: const TextStyle(color: Qk.textMuted, fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: onDownload,
              icon: const Icon(Icons.download, size: 18),
              label: const Text('Download'),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuorumRail extends StatelessWidget {
  final RoomState state;
  const _QuorumRail({required this.state});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Quorum — ${state.quorumRequired} of ${state.quorumRequired} required',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${state.signedCount}/${state.quorumRequired} signed',
                  style: const TextStyle(color: Qk.teal, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (final approver in state.approvers) ...[
              _ApproverRow(approver: approver),
              if (approver != state.approvers.last) const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _ApproverRow extends StatelessWidget {
  final ApproverStatus approver;
  const _ApproverRow({required this.approver});

  @override
  Widget build(BuildContext context) {
    final initials = approver.displayName
        .split(' ')
        .where((p) => p.isNotEmpty)
        .map((p) => p[0])
        .take(2)
        .join()
        .toUpperCase();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Qk.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: approver.signed
              ? Qk.emerald.withValues(alpha: 0.5)
              : approver.isCurrentUser
              ? Qk.blue.withValues(alpha: 0.5)
              : Qk.border,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: approver.signed
                ? Qk.emerald.withValues(alpha: 0.15)
                : Qk.card,
            child: Text(
              initials,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: approver.signed ? Qk.emerald : Qk.textMuted,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  approver.displayName,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: approver.isCurrentUser ? Qk.blue : Qk.text,
                  ),
                ),
                Text(
                  approver.signed
                      ? approver.motionConfirmed
                            ? 'Signed · signal confirmed ${_fmtTime(approver.signedAt)}'
                            : 'Signed · awaiting signal'
                      : approver.isCurrentUser
                      ? 'Your seat'
                      : 'Awaiting signature',
                  style: TextStyle(
                    fontSize: 12,
                    color: approver.motionConfirmed
                        ? Qk.emerald
                        : approver.signed
                        ? Qk.amberBright
                        : Qk.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (approver.signed)
            Icon(
              approver.motionConfirmed ? Icons.verified : Icons.draw_outlined,
              color: approver.motionConfirmed ? Qk.emerald : Qk.amberBright,
              size: 20,
            )
          else
            Icon(
              Icons.draw_outlined,
              color: approver.isCurrentUser ? Qk.blue : Qk.textFaint,
              size: 20,
            ),
        ],
      ),
    );
  }

  String _fmtTime(DateTime? t) {
    if (t == null) return '';
    final local = t.toLocal();
    return '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }
}

class _MotionCard extends StatelessWidget {
  final RoomState state;
  final bool sending;
  final VoidCallback onFallback;

  const _MotionCard({
    required this.state,
    required this.sending,
    required this.onFallback,
  });

  @override
  Widget build(BuildContext context) {
    final confirmed = state.approvers.where((a) => a.motionConfirmed).length;
    final deadline = state.motionDeadline;
    final remaining = deadline?.difference(DateTime.now());
    final windowLabel = remaining == null || remaining.isNegative
        ? 'window closed'
        : 'window closes in ${remaining.inSeconds}s';

    return Card(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Qk.amberBright.withValues(alpha: 0.4)),
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.vibration, color: Qk.amberBright, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Coordinated signal — $confirmed/${state.approvers.length} confirmed',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                Text(
                  windowLabel,
                  style: const TextStyle(color: Qk.textMuted, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'All approvers must shake their devices together to finish. '
              'This is a collaborative signal for the demo — it is not proof '
              'of physical presence.',
              style: TextStyle(color: Qk.textMuted, fontSize: 12, height: 1.5),
            ),
            const SizedBox(height: 14),
            if (state.canSubmitMotion) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Qk.amber.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Qk.amberBright.withValues(alpha: 0.5),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.screen_rotation,
                      color: Qk.amberBright,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Shake your device now — listening for motion…',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  key: const ValueKey('btn-motion-fallback'),
                  onPressed: sending ? null : onFallback,
                  icon: const Icon(Icons.touch_app, size: 18),
                  label: const Text(
                    'Demo fallback (web/desktop): tap to confirm',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Qk.blue,
                    side: const BorderSide(color: Qk.blue),
                  ),
                ),
              ),
            ] else
              Text(
                state.currentUserRole == UserRole.approver
                    ? 'You already confirmed — waiting for the remaining approvers…'
                    : 'Waiting for approvers to complete the coordinated signal…',
                style: const TextStyle(color: Qk.textMuted, fontSize: 13),
              ),
          ],
        ),
      ),
    );
  }
}
