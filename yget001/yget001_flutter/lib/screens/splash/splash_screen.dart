import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/navigation/cinematic_nav.dart';

/// Screen 1: Splash — Charminar silhouette fills with antique gold light while
/// a thin timeline rail draws underneath. Under 2.2 seconds and skippable.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2100),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) _goNext();
      });
    _ctrl.forward();
  }

  void _goNext() {
    if (_navigated || !mounted) return;
    _navigated = true;
    final done = ref.read(appSettingsProvider).onboardingCompleted;
    context.go(done ? '/discover' : '/onboarding');
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      body: AmbientBackdrop(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _goNext,
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      height: 220,
                      child: AnimatedBuilder(
                        animation: _ctrl,
                        builder: (context, _) => CustomPaint(
                          painter: CharminarSilhouettePainter(
                            progress: reduceMotion ? 1.0 : Curves.easeInOut.transform(_ctrl.value),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FadeTransition(
                      opacity: reduceMotion
                          ? const AlwaysStoppedAnimation(1.0)
                          : CurvedAnimation(
                              parent: _ctrl,
                              curve: const Interval(0.35, 1.0, curve: Curves.easeOut),
                            ),
                      child: Column(
                        children: [
                          Text(
                            'Footsteps of Time',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                  color: AppColors.parchment,
                                  letterSpacing: 0.4,
                                ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Every Place Has a Past.',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.antiqueGold,
                                  letterSpacing: 0.6,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    Text(
                      'Tap anywhere to skip',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
