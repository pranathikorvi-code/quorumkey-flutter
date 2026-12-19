// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';

import '../bank_group.dart';
import '../client.dart';
import '../error_text.dart';
import '../theme.dart';
import 'room_screen.dart';

/// Role-based home: admin creates requests, approvers join by room code,
/// everyone sees the active request list.
class HomeScreen extends StatefulWidget {
  final ProfileView user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<AuditEntryView>? _auditPreview;
  String? _auditError;
  final _activeRequestsKey = GlobalKey<_ActiveRequestsState>();

  final _title = TextEditingController();
  final _description = TextEditingController();
  final _changesSummary = TextEditingController();
  final _productName = TextEditingController();
  final _environment = TextEditingController(text: 'production');
  BankGroup? _bankGroup;
  final _roomCode = TextEditingController();
  bool _creating = false;
  String? _createError;
  CreatedRequest? _created;
  Uint8List? _evidenceBytes;
  String? _evidenceName;

  @override
  void initState() {
    super.initState();
    _title.addListener(() {
      if (_createError != null && mounted) {
        setState(() => _createError = null);
      }
    });
    _refresh();
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _changesSummary.dispose();
    _productName.dispose();
    _environment.dispose();
    _roomCode.dispose();
    super.dispose();
  }

  static const _evidenceExtensions = [
    'pdf',
    'txt',
    'json',
    'yaml',
    'yml',
    'csv',
  ];

  Future<void> _pickEvidence() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: _evidenceExtensions,
    );
    final file = files.firstOrNull;
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() {
      _evidenceBytes = bytes;
      _evidenceName = file.name;
    });
  }

  Future<void> _uploadEvidence(int requestId) async {
    final bytes = _evidenceBytes;
    final name = _evidenceName;
    if (bytes == null || name == null) return;
    final ticket = await client.quorum.getEvidenceUploadDescription(
      requestId,
      name,
      fileSizeBytes: bytes.lengthInBytes,
    );
    final uploader = FileUploader(ticket.uploadDescription);
    final uploaded = await uploader.uploadByteData(
      ByteData.view(bytes.buffer, bytes.offsetInBytes, bytes.lengthInBytes),
    );
    if (!uploaded) throw Exception('Evidence upload failed.');
    await client.quorum.confirmEvidenceUpload(requestId, ticket.path, name);
  }

  /// Refreshes only the data owned by this screen: the auditor's audit
  /// preview and the active-requests list (which polls itself). The request
  /// form's TextFields are never rebuilt by background refreshes.
  Future<void> _refresh() async {
    if (widget.user.role == UserRole.auditor) {
      try {
        final entries = await client.quorum.listAudit();
        if (mounted) {
          setState(() {
            _auditPreview = entries.take(5).toList();
            _auditError = null;
          });
        }
      } catch (e) {
        if (mounted) setState(() => _auditError = errorText(e));
      }
    }
    await _activeRequestsKey.currentState?.reload();
  }

  Future<void> _createRequest() async {
    final title = _title.text.trim();
    final description = _description.text.trim();
    final changes = _changesSummary.text.trim();
    final product = _productName.text.trim();
    final group = _bankGroup;
    if (title.isEmpty) {
      setState(() => _createError = 'Please enter a title.');
      return;
    }
    if (description.isEmpty) {
      setState(() => _createError = 'Please enter a description.');
      return;
    }
    if (changes.isEmpty) {
      setState(() => _createError = 'Please summarize the exact changes.');
      return;
    }
    if (product.isEmpty) {
      setState(() => _createError = 'Please enter the product/system name.');
      return;
    }
    if (group == null) {
      setState(() => _createError = 'Please choose a banking group.');
      return;
    }
    setState(() {
      _creating = true;
      _createError = null;
      _created = null;
    });
    try {
      final created = await client.quorum.createRequest(
        title: title,
        description: description,
        changesSummary: changes,
        productName: product,
        bankGroup: group,
        targetEnvironment: _environment.text.trim(),
      );
      if (_evidenceBytes != null) {
        try {
          await _uploadEvidence(created.requestId);
          _createError = null;
        } catch (e) {
          if (mounted) {
            _createError =
                'Request created, but evidence upload failed: ${errorText(e)}';
          }
        }
        _evidenceBytes = null;
        _evidenceName = null;
      }
      await _refresh();
      if (mounted) setState(() => _created = created);
    } catch (e) {
      if (mounted) setState(() => _createError = errorText(e));
    } finally {
      if (mounted) setState(() => _creating = false);
    }
  }

  /// Push a room screen and refresh the request list + form when the user
  /// comes back — the room may have rejected, approved, or archived it.
  Future<void> _pushRoom(Widget screen) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    if (!mounted) return;
    setState(() => _createError = null);
    _refresh();
  }

  Future<void> _joinByCode() async {
    final code = _roomCode.text.trim();
    if (code.isEmpty) return;
    try {
      final state = await client.quorum.joinRoom(code);
      _roomCode.clear();
      if (mounted) {
        await _pushRoom(RoomScreen(initial: state));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorText(e))),
        );
      }
    }
  }

  Future<void> _archive(RequestSummary summary) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Qk.card,
        title: const Text('Archive this request?'),
        content: Text(
          '"${summary.title}" will close and leave the active list. '
          'The audit log keeps the full record.',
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
      await client.quorum.archiveRequest(summary.requestId);
      await _refresh();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorText(e))),
        );
      }
    }
  }

  Future<void> _openRequest(RequestSummary summary) async {
    try {
      final state = await client.quorum.getRoom(summary.requestId);
      if (mounted) {
        await _pushRoom(RoomScreen(initial: state));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorText(e))),
        );
      }
    }
  }

  int _demoIndex = 0;

  /// Demo presets cycled by "Load demo data" — each click fills the form
  /// with the next scenario, looping back to the first after the last.
  static const _demoPresets = [
    (
      title: 'Increase UPI Daily Transaction Limit',
      product: 'Core Banking Switch v4.2',
      group: BankGroup.retail,
      description:
          'Raise the daily UPI transaction cap for retail customers '
          'following the revised NPCI circular and Q3 volume targets.',
      changes:
          'max_daily_limit: 100000 -> 200000\n'
          'per_txn_cap: 100000 -> 200000\n'
          'risk_scoring_threshold: 0.82 -> 0.78',
      environment: 'production',
    ),
    (
      title: 'Extend NEFT/RTGS Batch Timeout Window',
      product: 'Treasury Settlement Engine',
      group: BankGroup.treasury,
      description:
          'Widen the settlement batch timeout during the RBI-mandated '
          'evening maintenance window to prevent premature batch aborts.',
      changes:
          'batch_timeout_seconds: 300 -> 600\n'
          'retry_attempts: 2 -> 3\n'
          'maintenance_window: 22:00-23:30 IST',
      environment: 'production',
    ),
    (
      title: 'Tighten Card Fraud Velocity Rule',
      product: 'CardSwitch Risk Engine',
      group: BankGroup.risk,
      description:
          'Lower the per-card velocity threshold after a spike in '
          'cross-border e-commerce fraud attempts this week.',
      changes:
          'velocity_txn_per_hour: 12 -> 6\n'
          'cross_border_decline_mode: soft -> hard\n'
          'rule_id: FRAUD-VEL-042',
      environment: 'staging',
    ),
    (
      title: 'Rotate Core Banking TLS Certificate',
      product: 'CoreLedger API Gateway',
      group: BankGroup.itSecurity,
      description:
          'Replace the expiring wildcard TLS certificate on the core '
          'banking API gateway ahead of its 30-day expiry deadline.',
      changes:
          'tls_cert_cn: *.quorumkey.bank\n'
          'cert_expiry: 2026-11-30 -> 2027-11-30\n'
          'cipher_suite: TLS_AES_256_GCM_SHA384',
      environment: 'production',
    ),
    (
      title: 'Adjust Public API Rate Limits',
      product: 'Open Banking Partner API',
      group: BankGroup.corporate,
      description:
          'Raise partner API rate limits for corporate clients ahead of '
          'the new payroll-integration onboarding wave.',
      changes:
          'requests_per_second: 50 -> 120\n'
          'burst_capacity: 200 -> 400\n'
          'quota_tier: partner_gold',
      environment: 'staging',
    ),
  ];

  /// Demo helper: fills the create-request form with realistic predefined
  /// banking data, cycling through a different scenario on every click.
  /// Never submits — the user reviews and presses "Create request"
  /// themselves so the normal room-code flow runs.
  void _loadDemoData() {
    final preset = _demoPresets[_demoIndex % _demoPresets.length];
    final position = _demoIndex % _demoPresets.length + 1;
    _demoIndex++;
    setState(() {
      _title.text = preset.title;
      _productName.text = preset.product;
      _description.text = preset.description;
      _changesSummary.text = preset.changes;
      _environment.text = preset.environment;
      _bankGroup = preset.group;
      _createError = null;
      _created = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Demo scenario $position of ${_demoPresets.length} loaded — '
          'press "Create request" when ready.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = widget.user.role == UserRole.admin;
    final isApprover = widget.user.role == UserRole.approver;

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, ${widget.user.displayName.split(' ').first}',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _subtitle(),
                      style: const TextStyle(color: Qk.textMuted),
                    ),
                  ],
                ),
              ),
              if (isAdmin)
                TextButton.icon(
                  onPressed: _loadDemoData,
                  icon: const Icon(Icons.science_outlined, size: 16),
                  label: const Text('Load demo data'),
                  style: TextButton.styleFrom(foregroundColor: Qk.teal),
                ),
            ],
          ),
          const SizedBox(height: 24),
          if (isAdmin) ...[
            _CreateRequestCard(
              title: _title,
              description: _description,
              changesSummary: _changesSummary,
              productName: _productName,
              bankGroup: _bankGroup,
              onBankGroupChanged: (g) => setState(() => _bankGroup = g),
              environment: _environment,
              creating: _creating,
              error: _createError,
              created: _created,
              evidenceName: _evidenceName,
              onPickEvidence: _pickEvidence,
              onClearEvidence: () => setState(() {
                _evidenceBytes = null;
                _evidenceName = null;
              }),
              onCreate: _createRequest,
              onOpenRoom: (requestId) =>
                  _pushRoom(RoomScreen(requestId: requestId)),
            ),
            const SizedBox(height: 24),
          ],
          if (isApprover) ...[
            _JoinRoomCard(
              controller: _roomCode,
              onJoin: _joinByCode,
            ),
            const SizedBox(height: 24),
          ],
          if (widget.user.role == UserRole.auditor) ...[
            _AuditPreviewCard(
              entries: _auditPreview,
              error: _auditError,
            ),
            const SizedBox(height: 24),
          ],
          _ActiveRequests(
            key: _activeRequestsKey,
            onOpen: _openRequest,
            onArchive: _archive,
            showForAdmin: isAdmin,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  String _subtitle() => switch (widget.user.role) {
    UserRole.admin => 'Create approval requests and monitor live rooms.',
    UserRole.approver => 'Join a room with its code, review, and sign.',
    UserRole.auditor => 'Review the tamper-evident audit log.',
  };
}

class _CreateRequestCard extends StatelessWidget {
  final TextEditingController title;
  final TextEditingController description;
  final TextEditingController changesSummary;
  final TextEditingController productName;
  final BankGroup? bankGroup;
  final ValueChanged<BankGroup?> onBankGroupChanged;
  final TextEditingController environment;
  final bool creating;
  final String? error;
  final CreatedRequest? created;
  final String? evidenceName;
  final VoidCallback onPickEvidence;
  final VoidCallback onClearEvidence;
  final VoidCallback onCreate;
  final ValueChanged<int> onOpenRoom;

  const _CreateRequestCard({
    required this.title,
    required this.description,
    required this.changesSummary,
    required this.productName,
    required this.bankGroup,
    required this.onBankGroupChanged,
    required this.environment,
    required this.creating,
    required this.error,
    required this.created,
    required this.evidenceName,
    required this.onPickEvidence,
    required this.onClearEvidence,
    required this.onCreate,
    required this.onOpenRoom,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.add_circle_outline, color: Qk.teal, size: 20),
                const SizedBox(width: 8),
                Text(
                  'New approval request',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              key: const ValueKey('field-title'),
              controller: title,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'Production Configuration Change',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('field-product'),
              controller: productName,
              decoration: const InputDecoration(
                labelText: 'Product / system name',
                hintText: 'CoreLedger, TradePlus, CardSwitch…',
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<BankGroup>(
              key: const ValueKey('field-bank-group'),
              initialValue: bankGroup,
              decoration: const InputDecoration(
                labelText: 'Banking group',
              ),
              hint: const Text('Select a group'),
              items: [
                for (final g in BankGroup.values)
                  DropdownMenuItem(
                    value: g,
                    child: Text(bankGroupLabel(g)),
                  ),
              ],
              onChanged: onBankGroupChanged,
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('field-description'),
              controller: description,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'What changes, and why does it need approval?',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('field-changes'),
              controller: changesSummary,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Exact changes',
                hintText:
                    'Precisely what will be modified — approvers sign this.',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('field-environment'),
              controller: environment,
              decoration: const InputDecoration(
                labelText: 'Target environment',
                hintText: 'production',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onPickEvidence,
                    icon: Icon(
                      evidenceName == null
                          ? Icons.attach_file
                          : Icons.check_circle_outline,
                      size: 18,
                    ),
                    label: Text(
                      evidenceName == null
                          ? 'Attach evidence (optional)'
                          : 'Evidence: $evidenceName',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                if (evidenceName != null)
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    tooltip: 'Remove evidence',
                    onPressed: onClearEvidence,
                  ),
              ],
            ),
            if (error != null) ...[
              const SizedBox(height: 10),
              Text(error!, style: const TextStyle(color: Qk.red, fontSize: 13)),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const ValueKey('btn-create-request'),
              onPressed: creating ? null : onCreate,
              icon: creating
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFF06231F),
                      ),
                    )
                  : const Icon(Icons.send, size: 18),
              label: const Text('Create request'),
            ),
            if (created != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Qk.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Qk.teal.withValues(alpha: 0.4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Room created — share this code with approvers',
                      style: TextStyle(color: Qk.textMuted, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          created!.roomCode,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 4,
                            color: Qk.teal,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.copy, size: 18),
                          tooltip: 'Copy code',
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: created!.roomCode),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Room code copied')),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    FilledButton.tonalIcon(
                      onPressed: () => onOpenRoom(created!.requestId),
                      icon: const Icon(Icons.meeting_room_outlined, size: 18),
                      label: const Text('Open room'),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _JoinRoomCard extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onJoin;

  const _JoinRoomCard({required this.controller, required this.onJoin});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(Icons.meeting_room_outlined, color: Qk.blue, size: 20),
                SizedBox(width: 8),
                Text(
                  'Join an approval room',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const ValueKey('field-room-code'),
                    controller: controller,
                    textCapitalization: TextCapitalization.characters,
                    maxLength: 6,
                    decoration: const InputDecoration(
                      labelText: 'Room code',
                      counterText: '',
                      hintText: 'e.g. K7Q2MX',
                    ),
                    onSubmitted: (_) => onJoin(),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  key: const ValueKey('btn-join-room'),
                  onPressed: onJoin,
                  child: const Text('Join'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Active-requests list. Owns its own polling timer so background refreshes
/// rebuild only this widget — never the request form above it.
class _ActiveRequests extends StatefulWidget {
  final ValueChanged<RequestSummary> onOpen;
  final ValueChanged<RequestSummary> onArchive;
  final bool showForAdmin;

  const _ActiveRequests({
    super.key,
    required this.onOpen,
    required this.onArchive,
    required this.showForAdmin,
  });

  @override
  State<_ActiveRequests> createState() => _ActiveRequestsState();
}

class _ActiveRequestsState extends State<_ActiveRequests> {
  List<RequestSummary>? _requests;
  String? _error;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    if (widget.showForAdmin) _startPolling();
  }

  @override
  void didUpdateWidget(_ActiveRequests oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showForAdmin == oldWidget.showForAdmin) return;
    if (widget.showForAdmin) {
      _startPolling();
    } else {
      _poll?.cancel();
      _poll = null;
    }
  }

  void _startPolling() {
    _load();
    // Keep the list fresh so requests that expire or get closed elsewhere
    // don't linger as "Pending" while the user sits on this screen.
    _poll = Timer.periodic(const Duration(seconds: 15), (_) => _load());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> reload() => _load();

  Future<void> _load() async {
    try {
      final requests = await client.quorum.listActiveRequests();
      if (mounted) {
        setState(() {
          _requests = requests;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = errorText(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.showForAdmin) {
      return const SizedBox.shrink();
    }
    final requests = _requests;
    final error = _error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Active requests',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        if (error != null)
          Text(error, style: const TextStyle(color: Qk.red, fontSize: 13))
        else if (requests == null)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            ),
          )
        else if (requests.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text(
                  'No pending requests. Create one above to start a room.',
                  style: TextStyle(color: Qk.textMuted),
                ),
              ),
            ),
          )
        else
          for (final r in requests) ...[
            _RequestTile(
              summary: r,
              onTap: () => widget.onOpen(r),
              onArchive: () => widget.onArchive(r),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );
  }
}

class _RequestTile extends StatelessWidget {
  final RequestSummary summary;
  final VoidCallback onTap;
  final VoidCallback onArchive;

  const _RequestTile({
    required this.summary,
    required this.onTap,
    required this.onArchive,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Room ${summary.roomCode} · ${summary.signedCount}/${summary.quorumRequired} signed · by ${summary.requestedByName}',
                      style: const TextStyle(
                        color: Qk.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              _StatusChip(status: summary.status),
              IconButton(
                key: ValueKey('btn-archive-${summary.requestId}'),
                icon: const Icon(Icons.archive_outlined, size: 18),
                tooltip: 'Archive request',
                onPressed: onArchive,
              ),
              const Icon(Icons.chevron_right, color: Qk.textFaint),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuditPreviewCard extends StatelessWidget {
  final List<AuditEntryView>? entries;
  final String? error;

  const _AuditPreviewCard({required this.entries, required this.error});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent audit activity',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Newest first — open the Audit log tab for the full record.',
          style: TextStyle(color: Qk.textMuted, fontSize: 12),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: error != null
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      error!,
                      style: const TextStyle(color: Qk.red, fontSize: 13),
                    ),
                  )
                : entries == null
                ? const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : entries!.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(
                      child: Text(
                        'No audit entries yet.',
                        style: TextStyle(color: Qk.textMuted),
                      ),
                    ),
                  )
                : Column(
                    children: [
                      for (var i = 0; i < entries!.length; i++) ...[
                        _AuditPreviewRow(entry: entries![i]),
                        if (i < entries!.length - 1)
                          const Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                          ),
                      ],
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _AuditPreviewRow extends StatelessWidget {
  final AuditEntryView entry;
  const _AuditPreviewRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    final time = entry.createdAt.toLocal();
    final label =
        '${time.year}-${time.month.toString().padLeft(2, '0')}-'
        '${time.day.toString().padLeft(2, '0')} '
        '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          const Icon(Icons.fiber_manual_record, size: 8, color: Qk.teal),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              entry.action,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Qk.textFaint,
              fontSize: 11,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final ApprovalStatus status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      ApprovalStatus.pending => ('Pending', Qk.amberBright),
      ApprovalStatus.approved => ('Approved', Qk.emerald),
      ApprovalStatus.rejected => ('Rejected', Qk.red),
      ApprovalStatus.expired => ('Expired', Qk.textMuted),
      ApprovalStatus.cancelled => ('Cancelled', Qk.textMuted),
      ApprovalStatus.archived => ('Archived', Qk.textMuted),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
