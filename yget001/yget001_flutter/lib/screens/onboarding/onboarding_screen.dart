import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';

/// Screen 2: Four-page Onboarding with permission explanations.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageCtrl = PageController();
  int _index = 0;

  static const _pages = [
    (
      title: 'Places remember more than you think.',
      body:
          'Uncover four verified layers at every monument: Time, Stories, Memories, and Hidden Details—each carrying its real source and license.',
      icon: Icons.account_balance_rounded,
      accent: AppColors.antiqueGold,
      note: 'All historical photography is sourced with transparent provenance.',
    ),
    (
      title: 'Reveal the past through your camera.',
      body:
          'Use Time Camera to overlay archival photographs on the live scene or compare oldest-to-newest views with a smooth glass slider.',
      icon: Icons.camera_enhance_rounded,
      accent: AppColors.softCyan,
      note: 'Camera permission is requested only when you launch Time Camera.',
    ),
    (
      title: 'Discover stories hidden in familiar places.',
      body:
          'Follow live maps to lesser-known sites, ask the grounded Footsteps AI Time Guide, and reach Nearby Help emergency services anytime.',
      icon: Icons.auto_awesome_rounded,
      accent: AppColors.electricViolet,
      note: 'Foreground location only — zero background tracking.',
    ),
    (
      title: 'Explore. Remember. Preserve.',
      body:
          'Check sourced monument condition cards, submit damage reports, and connect citizens with the Government Heritage Panel.',
      icon: Icons.shield_outlined,
      accent: AppColors.mutedTeal,
      note: 'Community memories & pins are moderated before becoming public.',
    ),
  ];

  Future<void> _finish() async {
    await ref.read(appSettingsProvider.notifier).completeOnboarding();
    if (mounted) context.go('/discover');
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AmbientBackdrop(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: _finish,
                      child: const Text('Skip'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageCtrl,
                  itemCount: _pages.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (context, i) {
                    final p = _pages[i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GlassSurface(
                            borderRadius: AppRadii.lgBorder,
                            padding: const EdgeInsets.all(28),
                            glowColor: p.accent,
                            child: Icon(p.icon, size: 64, color: p.accent),
                          ),
                          const SizedBox(height: AppSpacing.xxl),
                          Text(
                            p.title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            p.body,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          GlassSurface(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm,
                            ),
                            borderRadius: AppRadii.pillBorder,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.verified_user_outlined,
                                    size: 16, color: p.accent),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    p.note,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.labelSmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: List.generate(
                        _pages.length,
                        (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.only(right: 6),
                          width: _index == i ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _index == i
                                ? AppColors.antiqueGold
                                : Colors.white.withValues(alpha: 0.2),
                            borderRadius: AppRadii.pillBorder,
                          ),
                        ),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () {
                        if (_index < _pages.length - 1) {
                          _pageCtrl.nextPage(
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeOut,
                          );
                        } else {
                          _finish();
                        }
                      },
                      icon: Icon(
                        _index == _pages.length - 1
                            ? Icons.explore_rounded
                            : Icons.arrow_forward_rounded,
                        size: 18,
                      ),
                      label: Text(_index == _pages.length - 1 ? 'Start Exploring' : 'Next'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
