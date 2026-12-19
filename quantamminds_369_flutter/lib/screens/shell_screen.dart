// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';

import '../theme.dart';
import 'account_screen.dart';
import 'audit_screen.dart';
import 'backend_security_screen.dart';
import 'home_screen.dart';

/// Console shell (Layout B): sidebar navigation on wide screens, bottom
/// navigation on phones.
class ShellScreen extends StatefulWidget {
  final ProfileView user;

  const ShellScreen({super.key, required this.user});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _index = 0;

  bool get _canAudit =>
      widget.user.role == UserRole.admin ||
      widget.user.role == UserRole.auditor;

  List<_NavItem> get _items => [
    const _NavItem(icon: Icons.dashboard_outlined, label: 'Home'),
    if (_canAudit) ...[
      const _NavItem(icon: Icons.fact_check_outlined, label: 'Audit log'),
      const _NavItem(icon: Icons.shield_outlined, label: 'Backend'),
    ],
    const _NavItem(icon: Icons.person_outline, label: 'Account'),
  ];

  Widget _pageFor(int index) {
    final auditIndex = _canAudit ? 1 : -1;
    final securityIndex = _canAudit ? 2 : -1;
    if (_canAudit && index == auditIndex) return const AuditScreen();
    if (_canAudit && index == securityIndex) {
      return const BackendSecurityScreen();
    }
    if (index == _items.length - 1) {
      return AccountScreen(user: widget.user);
    }
    return HomeScreen(user: widget.user);
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width >= 900;

    if (wide) {
      return Scaffold(
        body: Row(
          children: [
            _Sidebar(
              items: _items,
              selected: _index,
              onSelect: (i) => setState(() => _index = i),
              user: widget.user,
            ),
            const VerticalDivider(width: 1, color: Qk.border),
            Expanded(child: _pageFor(_index)),
          ],
        ),
      );
    }

    return Scaffold(
      body: _pageFor(_index),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Qk.surface,
        indicatorColor: Qk.card,
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          for (final item in _items)
            NavigationDestination(
              icon: Icon(item.icon),
              label: item.label,
              selectedIcon: Icon(item.icon, color: Qk.teal),
            ),
        ],
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}

class _Sidebar extends StatelessWidget {
  final List<_NavItem> items;
  final int selected;
  final ValueChanged<int> onSelect;
  final ProfileView user;

  const _Sidebar({
    required this.items,
    required this.selected,
    required this.onSelect,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 232,
      color: Qk.surface,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Qk.card,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: Qk.teal, width: 1.2),
                  ),
                  child: const Icon(Icons.key, color: Qk.teal, size: 18),
                ),
                const SizedBox(width: 10),
                const Text(
                  'QuorumKey',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          for (var i = 0; i < items.length; i++)
            _SidebarTile(
              icon: items[i].icon,
              label: items[i].label,
              selected: i == selected,
              onTap: () => onSelect(i),
            ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.displayName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                Text(
                  _roleLabel(user.role),
                  style: const TextStyle(color: Qk.textMuted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _roleLabel(UserRole role) => switch (role) {
    UserRole.admin => 'Administrator',
    UserRole.approver => 'Approver',
    UserRole.auditor => 'Auditor',
  };
}

class _SidebarTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SidebarTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Material(
        color: selected ? Qk.card : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: selected ? Qk.teal : Qk.textMuted,
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    color: selected ? Qk.text : Qk.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
