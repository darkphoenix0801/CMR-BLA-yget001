import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../client.dart';
import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';
import '../emergency/nearby_help_sheet.dart';

/// Screen 3: Discover Home — Greeting header, coarse area, Daily Time Capsule,
/// search + category chips, nearby discovery cards, rule-based recommendations,
/// and quick entry to Story Vault, Authenticity Center, and Add Place Pin.
class DiscoverHomeScreen extends ConsumerWidget {
  const DiscoverHomeScreen({super.key});

  static const _categories = [
    'All',
    'Monument',
    'Fortress',
    'Necropolis',
    'Institutional',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locAsync = ref.watch(currentLocationProvider);
    final placesAsync = ref.watch(placesProvider);
    final capsuleAsync = ref.watch(dailyTimeCapsuleProvider);
    final recsAsync = ref.watch(recommendationsProvider);
    final activeCategory = ref.watch(placeCategoryFilterProvider);
    ref.watch(authVersionProvider);
    final isSignedIn = client.auth.isAuthenticated;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.antiqueGold,
          backgroundColor: AppColors.obsidian,
          onRefresh: () async {
            ref.invalidate(placesProvider);
            ref.invalidate(dailyTimeCapsuleProvider);
            ref.invalidate(recommendationsProvider);
          },
          child: CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Footsteps of Time',
                              style: Theme.of(context).textTheme.displayMedium
                                  ?.copyWith(color: AppColors.parchment),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: AppColors.antiqueGold,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    locAsync.when(
                                      data: (l) => l.isLiveGps
                                          ? 'Hyderabad • Live GPS'
                                          : 'Hyderabad (Charminar area)',
                                      loading: () => 'Locating…',
                                      error: (_, _) => 'Hyderabad',
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelSmall,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Profile / Settings
                      IconButton(
                        tooltip: isSignedIn
                            ? 'Profile (Signed in)'
                            : 'Sign in / Profile & Heritage Authority',
                        onPressed: () => context.push('/profile'),
                        icon: Icon(
                          isSignedIn
                              ? Icons.person_rounded
                              : Icons.person_outline_rounded,
                          color: isSignedIn ? AppColors.antiqueGold : null,
                        ),
                      ),
                      // Emergency SOS button (Rescue Red ONLY for emergency!)
                      Semantics(
                        button: true,
                        label: 'Open Nearby Help emergency services',
                        child: Material(
                          color: AppColors.rescueRed,
                          borderRadius: AppRadii.pillBorder,
                          child: InkWell(
                            borderRadius: AppRadii.pillBorder,
                            onTap: () => NearbyHelpSheet.show(context),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.emergency_rounded,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'SOS',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Search bar + category pills
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Column(
                    children: [
                      TextField(
                        onChanged: (v) =>
                            ref.read(placeSearchQueryProvider.notifier).state =
                                v,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: AppColors.antiqueGold,
                          ),
                          hintText: 'Search monuments, eras, architecture…',
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 36,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _categories.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, i) {
                            final cat = _categories[i];
                            final selected = activeCategory == cat;
                            return ChoiceChip(
                              label: Text(cat),
                              selected: selected,
                              onSelected: (_) =>
                                  ref
                                          .read(
                                            placeCategoryFilterProvider
                                                .notifier,
                                          )
                                          .state =
                                      cat,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Quick civic / discovery strip
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _QuickActionPill(
                        icon: Icons.auto_stories_outlined,
                        label: 'Story Vault',
                        color: AppColors.layerStories,
                        onTap: () => context.push('/stories'),
                      ),
                      const SizedBox(width: 8),
                      _QuickActionPill(
                        icon: Icons.verified_outlined,
                        label: 'Authenticity Center',
                        color: AppColors.layerTime,
                        onTap: () => context.push('/authenticity'),
                      ),
                      const SizedBox(width: 8),
                      _QuickActionPill(
                        icon: Icons.add_location_alt_outlined,
                        label: 'Mark Unknown Place',
                        color: AppColors.layerHidden,
                        onTap: () => context.push('/add-pin'),
                      ),
                      const SizedBox(width: 8),
                      _QuickActionPill(
                        icon: Icons.account_balance_outlined,
                        label: 'Authority Panel',
                        color: AppColors.mutedTeal,
                        onTap: () =>
                            ref
                                    .read(authorityPanelOpenProvider.notifier)
                                    .state =
                                true,
                      ),
                    ],
                  ),
                ),
              ),

              // Daily Time Capsule
              SliverToBoxAdapter(
                child: capsuleAsync.when(
                  data: (capsule) {
                    if (capsule == null) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: TactilePress(
                        semanticLabel:
                            'Open daily time capsule ${capsule.place.name}',
                        onTap: () =>
                            context.push('/place/${capsule.place.slug}'),
                        child: GlassSurface(
                          borderRadius: AppRadii.lgBorder,
                          borderColor: AppColors.antiqueGold.withValues(
                            alpha: 0.4,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  HeritageImage(
                                    url: capsule.asset.thumbnailUrl,
                                    height: 170,
                                    width: double.infinity,
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(AppRadii.lg),
                                    ),
                                    semanticLabel: capsule.asset.title,
                                  ),
                                  Positioned(
                                    top: 12,
                                    left: 12,
                                    child: StatusBadgeChip(
                                      label: capsule.dateLabel,
                                      color: AppColors.antiqueGold,
                                      icon: Icons.history_rounded,
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      capsule.place.name,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.headlineMedium,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      capsule.teaser,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      capsule.sourceAttribution,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: AppColors.antiqueGold,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  loading: () => const Padding(
                    padding: EdgeInsets.all(16),
                    child: SkeletonBox(height: 230),
                  ),
                  error: (_, _) => const SizedBox.shrink(),
                ),
              ),

              // Section heading: Nearby Heritage Discoveries
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Hyderabad Heritage',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      placesAsync.whenOrNull(
                            data: (p) => Text(
                              '${p.total} sourced',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: AppColors.antiqueGold),
                            ),
                          ) ??
                          const SizedBox.shrink(),
                    ],
                  ),
                ),
              ),

              // Place cards (NO BackdropFilter blur inside scrolling list!)
              placesAsync.when(
                data: (data) {
                  if (data.items.isEmpty) {
                    return const SliverToBoxAdapter(
                      child: StatePanel(
                        icon: Icons.search_off_rounded,
                        title: 'No matching heritage places',
                        message: 'Try clearing your search or selecting "All".',
                      ),
                    );
                  }
                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverList.separated(
                      itemCount: data.items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, i) =>
                          _PlaceCard(summary: data.items[i]),
                    ),
                  );
                },
                loading: () => SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverList.separated(
                    itemCount: 3,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, _) => const SkeletonBox(height: 132),
                  ),
                ),
                error: (err, _) => SliverToBoxAdapter(
                  child: StatePanel(
                    icon: Icons.cloud_off_rounded,
                    title: 'Could not load monuments',
                    message: formatApiError(err),
                    actionLabel: 'Retry',
                    onAction: () => ref.invalidate(placesProvider),
                  ),
                ),
              ),

              // Recommendations with plain-language reasons
              recsAsync.when(
                data: (recs) {
                  if (recs.isEmpty) {
                    return const SliverToBoxAdapter(child: SizedBox.shrink());
                  }
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 22, 16, 110),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Recommended For You',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 10),
                          ...recs
                              .take(3)
                              .map(
                                (r) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: GlassSurface(
                                    onTap: () => context.push(
                                      '/place/${r.placeSummary.place.slug}',
                                    ),
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      children: [
                                        HeritageImage(
                                          url: r
                                              .placeSummary
                                              .place
                                              .coverThumbnailUrl,
                                          width: 58,
                                          height: 58,
                                          borderRadius: AppRadii.smBorder,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                r.placeSummary.place.name,
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.titleMedium,
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                r.reason,
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.bodyMedium,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Icon(
                                          Icons.chevron_right_rounded,
                                          color: AppColors.textMuted,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                        ],
                      ),
                    ),
                  );
                },
                loading: () =>
                    const SliverToBoxAdapter(child: SizedBox(height: 110)),
                error: (_, _) =>
                    const SliverToBoxAdapter(child: SizedBox(height: 110)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionPill extends StatelessWidget {
  const _QuickActionPill({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: AppRadii.pillBorder,
      borderColor: color.withValues(alpha: 0.35),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  const _PlaceCard({required this.summary});

  final PlaceSummaryDto summary;

  @override
  Widget build(BuildContext context) {
    final p = summary.place;
    final condColor = HeritageLabels.conditionColor(summary.conditionStatus);

    return TactilePress(
      semanticLabel: 'Open ${p.name} heritage profile',
      onTap: () => context.push('/place/${p.slug}'),
      child: GlassSurface(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'place-hero-${p.slug}',
              child: HeritageImage(
                url: p.coverThumbnailUrl,
                width: 98,
                height: 108,
                borderRadius: AppRadii.smBorder,
                semanticLabel: p.name,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          p.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      if (p.isHiddenOrLesserKnown)
                        const StatusBadgeChip(
                          label: 'Hidden',
                          color: AppColors.softCyan,
                          compact: true,
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${p.era} • ${HeritageLabels.formatDistance(summary.distanceMeters)}',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  const SizedBox(height: 6),
                  StatusBadgeChip(
                    label: HeritageLabels.conditionText(
                      summary.conditionStatus,
                    ),
                    color: condColor,
                    compact: true,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _LayerDotCount(
                        color: AppColors.layerTime,
                        text: '${summary.assetCount} photos',
                      ),
                      _LayerDotCount(
                        color: AppColors.layerStories,
                        text: '${summary.storyCount} stories',
                      ),
                      _LayerDotCount(
                        color: AppColors.layerHidden,
                        text: '${summary.hiddenDetailCount} details',
                      ),
                    ],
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

class _LayerDotCount extends StatelessWidget {
  const _LayerDotCount({required this.color, required this.text});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(text, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
