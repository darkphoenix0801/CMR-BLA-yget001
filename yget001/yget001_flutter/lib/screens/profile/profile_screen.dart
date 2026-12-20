import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';

/// Screen 23: Profile & Serverpod Authentication.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late bool _startedUnauthenticated;
  bool _closedAfterLogin = false;

  @override
  void initState() {
    super.initState();
    _startedUnauthenticated = !client.auth.isAuthenticated;
    client.auth.authInfoListenable.addListener(_onAuthChanged);
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }

  void _onAuthChanged() {
    if (!mounted) return;
    if (client.auth.isAuthenticated) {
      if (_startedUnauthenticated) {
        _completeSignInAndClose();
      } else {
        setState(() {});
      }
    } else {
      _startedUnauthenticated = true;
      _closedAfterLogin = false;
      setState(() {});
    }
  }

  void _completeSignInAndClose() {
    if (_closedAfterLogin || !mounted) return;
    _closedAfterLogin = true;
    ref.read(authVersionProvider.notifier).state++;
    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger?.showSnackBar(
      const SnackBar(
        duration: Duration(seconds: 2),
        content: Text('Signed in successfully.'),
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (context.canPop()) {
        context.pop(true);
      } else {
        context.go('/discover');
      }
    });
  }

  void _closeAndOpenAuthorityPanel() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/discover');
    }
    ref.read(authorityPanelOpenProvider.notifier).state = true;
  }

  @override
  Widget build(BuildContext context) {
    final authed = client.auth.isAuthenticated;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Account')),
      body: AmbientBackdrop(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (!authed) ...[
              GlassSurface(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sign In',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sign in to submit community memories, unknown-area pins, damage reports, and save collections. Exploration works without an account.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Card(
                color: AppColors.obsidian,
                shape: RoundedRectangleBorder(borderRadius: AppRadii.mdBorder),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SignInWidget(
                    client: client,
                    onAuthenticated: _completeSignInAndClose,
                    onError: (err) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Sign-in failed: $err')),
                      );
                    },
                  ),
                ),
              ),
            ] else ...[
              GlassSurface(
                padding: const EdgeInsets.all(16),
                borderColor: AppColors.mutedTeal.withValues(alpha: 0.45),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.antiqueGold,
                      child: Icon(
                        Icons.person_rounded,
                        color: AppColors.midnightInk,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Signed In',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            'Account synced with Footsteps Serverpod backend',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        await client.auth.signOutDevice();
                        if (!mounted) return;
                        ref.read(authVersionProvider.notifier).state++;
                        setState(() {});
                      },
                      child: const Text('Sign Out'),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            GlassSurface(
              onTap: _closeAndOpenAuthorityPanel,
              padding: const EdgeInsets.all(14),
              borderColor: AppColors.mutedTeal.withValues(alpha: 0.4),
              child: const Row(
                children: [
                  Icon(
                    Icons.account_balance_outlined,
                    color: AppColors.mutedTeal,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Open Government Heritage Panel (Side Panel)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 10),
            GlassSurface(
              onTap: () => context.push('/authenticity'),
              padding: const EdgeInsets.all(14),
              child: const Row(
                children: [
                  Icon(Icons.verified_outlined, color: AppColors.antiqueGold),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Authenticity Center & Attributions',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 10),
            GlassSurface(
              onTap: () => context.push('/settings'),
              padding: const EdgeInsets.all(14),
              child: const Row(
                children: [
                  Icon(Icons.settings_outlined, color: AppColors.softCyan),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Settings & Privacy',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
