import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/navigation/cinematic_nav.dart';
import '../authority/government_heritage_panel.dart';
import '../guide/footsteps_guide_sheet.dart';

/// Main adaptive shell hosting the 4 root tabs:
/// Discover | Map | [Raised Time Camera] | Journeys | Saved | [Time Orb]
/// AND the adaptive Government Heritage Panel:
/// - Wide / tablet (>= 920 dp): persistent right-hand side panel
/// - Phone (< 920 dp): slide-over glass side drawer opened via edge tab or menu
class AppShell extends ConsumerWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _openTimeOrb(BuildContext context, WidgetRef ref) async {
    try {
      final list = await ref.read(placesProvider.future);
      if (list.items.isNotEmpty && context.mounted) {
        final first = list.items.first.place;
        await FootstepsGuideSheet.show(
          context,
          placeId: first.id!,
          placeName: first.name,
          placeSlug: first.slug,
        );
        return;
      }
    } catch (_) {}
    if (context.mounted) {
      await FootstepsGuideSheet.show(
        context,
        placeId: 1,
        placeName: 'Charminar',
        placeSlug: 'charminar',
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 920;
    final panelOpen = ref.watch(authorityPanelOpenProvider);
    final reduceEffects = ref.watch(appSettingsProvider).reduceEffects;

    final mainBody = AmbientBackdrop(
      child: Stack(
        children: [
          navigationShell,
          // Subtle right-edge "Authority" tab on mobile phones
          if (!isWide && !panelOpen)
            Positioned(
              right: 0,
              top: MediaQuery.sizeOf(context).height * 0.42,
              child: Semantics(
                button: true,
                label: 'Open Government Heritage Panel side drawer',
                child: GestureDetector(
                  onTap: () =>
                      ref.read(authorityPanelOpenProvider.notifier).state = true,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.obsidian.withValues(alpha: 0.88),
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(14),
                      ),
                      border: Border.all(
                        color: AppColors.mutedTeal.withValues(alpha: 0.5),
                      ),
                    ),
                    child: const RotatedBox(
                      quarterTurns: 3,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.account_balance_outlined,
                              size: 13, color: AppColors.mutedTeal),
                          SizedBox(width: 4),
                          Text(
                            'Authority',
                            style: TextStyle(
                              color: AppColors.mutedTeal,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // Floating frosted bottom nav pill + Time Orb
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: GlassBottomNavPill(
              selectedIndex: navigationShell.currentIndex,
              reduceEffects: reduceEffects,
              onSelectTab: (idx) => navigationShell.goBranch(
                idx,
                initialLocation: idx == navigationShell.currentIndex,
              ),
              onOpenCamera: () => context.push('/camera/charminar'),
              onOpenGuide: () => _openTimeOrb(context, ref),
            ),
          ),

          // Slide-over glass side drawer on phones
          if (!isWide && panelOpen) ...[
            Positioned.fill(
              child: GestureDetector(
                onTap: () =>
                    ref.read(authorityPanelOpenProvider.notifier).state = false,
                child: Container(color: Colors.black.withValues(alpha: 0.52)),
              ),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              right: 0,
              width: (width * 0.88).clamp(300.0, 420.0),
              child: GovernmentHeritagePanel(
                onClose: () =>
                    ref.read(authorityPanelOpenProvider.notifier).state = false,
              ),
            ),
          ],
        ],
      ),
    );

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            Expanded(child: mainBody),
            const SizedBox(
              width: 380,
              child: GovernmentHeritagePanel(),
            ),
          ],
        ),
      );
    }
    return Scaffold(body: mainBody);
  }
}
