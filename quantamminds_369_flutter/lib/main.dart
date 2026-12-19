// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'error_text.dart';
import 'screens/sign_in_screen.dart';
import 'screens/shell_screen.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();

  // Idempotent: creates the five fixed demo accounts, then seeds sample
  // approval requests with a real audit trail (dev only, never duplicates).
  client.seed
      .seedDemoAccounts()
      .then((_) => client.seed.seedDemoRequests())
      .catchError((Object e) {
        debugPrint('Demo seeding skipped: $e');
        return 0;
      });

  runApp(const QuorumKeyApp());
}

class QuorumKeyApp extends StatelessWidget {
  const QuorumKeyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuorumKey',
      debugShowCheckedModeBanner: false,
      theme: buildQkTheme(),
      home: const _AuthGate(),
    );
  }
}

/// Shows sign-in when logged out, loads the caller's QuorumKey role when
/// logged in, and hands off to the console shell.
class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  ProfileView? _user;
  bool _loadingProfile = false;
  String? _profileError;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_onAuthChanged);
    _onAuthChanged();
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }

  Future<void> _onAuthChanged() async {
    if (!client.auth.isAuthenticated) {
      setState(() {
        _user = null;
        _profileError = null;
      });
      return;
    }
    setState(() {
      _loadingProfile = true;
      _profileError = null;
    });
    try {
      final user = await client.quorum.getMe();
      if (mounted) {
        setState(() {
          _user = user;
          _profileError = user == null
              ? 'This account has no QuorumKey role. '
                    'Sign in with a demo account.'
              : null;
          _loadingProfile = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _profileError = errorText(e);
          _loadingProfile = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!client.auth.isAuthenticated) return const SignInScreen();
    if (_loadingProfile) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final user = _user;
    if (user == null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.badge_outlined,
                  color: Qk.amberBright,
                  size: 40,
                ),
                const SizedBox(height: 16),
                Text(
                  _profileError ?? 'No role assigned.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Qk.textMuted),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    OutlinedButton(
                      onPressed: _onAuthChanged,
                      child: const Text('Retry'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () => client.auth.signOutDevice(),
                      child: const Text('Sign out'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }
    return ShellScreen(user: user);
  }
}
