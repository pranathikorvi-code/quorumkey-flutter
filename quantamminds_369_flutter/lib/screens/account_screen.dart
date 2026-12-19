// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../error_text.dart';
import '../theme.dart';

class AccountScreen extends StatelessWidget {
  final ProfileView user;

  const AccountScreen({super.key, required this.user});

  Future<void> _signOut(BuildContext context) async {
    await client.auth.signOutDevice();
  }

  Future<void> _deleteAccount(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Qk.card,
        title: const Text('Delete account?'),
        content: const Text(
          'This permanently deletes your account, your signing keys, and '
          'your seats on pending requests. Approved history stays in the '
          'audit log. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Qk.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete forever'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    try {
      await client.quorum.deleteMyAccount();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorText(e))));
      }
      return;
    }
    // The server already removed the auth user; clear the local session too.
    try {
      await client.auth.signOutDevice();
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final initials = user.displayName
        .split(' ')
        .where((p) => p.isNotEmpty)
        .map((p) => p[0])
        .take(2)
        .join()
        .toUpperCase();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Account',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Qk.teal.withValues(alpha: 0.15),
                  child: Text(
                    initials,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Qk.teal,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  user.displayName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  style: const TextStyle(color: Qk.textMuted, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Qk.blue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Qk.blue.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    _roleLabel(user.role),
                    style: const TextStyle(
                      color: Qk.blue,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your signing key',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                const Text(
                  'An Ed25519 key pair is generated on this device the first '
                  'time you sign. The private key never leaves this device '
                  'and is never sent to the server.',
                  style: TextStyle(
                    color: Qk.textMuted,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (user.role == UserRole.admin) ...[
          const SizedBox(height: 20),
          const _TeamAccessCard(),
        ],
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: () => _signOut(context),
          icon: const Icon(Icons.logout, size: 18),
          label: const Text('Sign out'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Qk.red,
            side: const BorderSide(color: Qk.red),
          ),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          key: const ValueKey('btn-delete-account'),
          onPressed: () => _deleteAccount(context),
          icon: const Icon(Icons.delete_forever_outlined, size: 18),
          label: const Text('Delete account and all my data'),
          style: TextButton.styleFrom(foregroundColor: Qk.red),
        ),
      ],
    );
  }

  String _roleLabel(UserRole role) => switch (role) {
    UserRole.admin => 'Administrator',
    UserRole.approver => 'Approver',
    UserRole.auditor => 'Auditor',
  };
}

/// Admin-only card listing every QuorumKey account with archive/restore
/// controls. Archived accounts cannot sign in.
class _TeamAccessCard extends StatefulWidget {
  const _TeamAccessCard();

  @override
  State<_TeamAccessCard> createState() => _TeamAccessCardState();
}

class _TeamAccessCardState extends State<_TeamAccessCard> {
  List<UserDirectoryEntry>? _users;
  String? _error;
  String? _busyEmail;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final users = await client.quorum.listUserDirectory();
      if (mounted) {
        setState(() {
          _users = users;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = errorText(e));
    }
  }

  Future<void> _toggle(UserDirectoryEntry entry) async {
    final archived = !entry.isArchived;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Qk.card,
        title: Text(archived ? 'Archive this account?' : 'Restore account?'),
        content: Text(
          archived
              ? '${entry.displayName} (${entry.email}) will no longer be '
                    'able to sign in. Their data and audit history are kept.'
              : '${entry.displayName} (${entry.email}) will be able to '
                    'sign in again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(archived ? 'Archive' : 'Restore'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busyEmail = entry.email);
    try {
      await client.quorum.setUserArchived(
        entry.email,
        archived: archived,
      );
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              archived
                  ? '${entry.displayName} archived — they can no longer sign in.'
                  : '${entry.displayName} restored — they can sign in again.',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorText(e))));
      }
    } finally {
      if (mounted) setState(() => _busyEmail = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final users = _users;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Team access',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            const Text(
              'Archived accounts cannot sign in. Archiving is recorded in '
              'the audit log.',
              style: TextStyle(color: Qk.textMuted, fontSize: 13),
            ),
            const SizedBox(height: 12),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Qk.red, fontSize: 13))
            else if (users == null)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              for (final u in users) _userRow(u),
          ],
        ),
      ),
    );
  }

  Widget _userRow(UserDirectoryEntry u) {
    final busy = _busyEmail == u.email;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  u.displayName,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: u.isArchived ? Qk.textMuted : null,
                  ),
                ),
                Text(
                  u.email,
                  style: const TextStyle(color: Qk.textMuted, fontSize: 12),
                ),
              ],
            ),
          ),
          _roleChip(u.role),
          const SizedBox(width: 8),
          if (u.isArchived)
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Text(
                'Archived',
                style: TextStyle(color: Qk.red, fontSize: 12),
              ),
            ),
          busy
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : TextButton(
                  onPressed: () => _toggle(u),
                  child: Text(u.isArchived ? 'Restore' : 'Archive'),
                ),
        ],
      ),
    );
  }

  Widget _roleChip(UserRole role) {
    final (label, color) = switch (role) {
      UserRole.admin => ('Admin', Qk.teal),
      UserRole.approver => ('Approver', Qk.blue),
      UserRole.auditor => ('Auditor', Qk.amberBright),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
