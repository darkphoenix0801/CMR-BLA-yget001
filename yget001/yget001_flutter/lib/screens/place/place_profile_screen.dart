import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../services/emergency_actions.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';
import '../guide/footsteps_guide_sheet.dart';

/// Screen 6: Place Profile — Edge-to-edge hero parallax, frosted title plate,
/// 4 discovery layer chips (TIME, STORIES, MEMORIES, HIDDEN DETAILS), condition badge,
/// Time Camera & Past vs Present CTAs, Authenticity summary, and Time Orb trigger.
class PlaceProfileScreen extends ConsumerWidget {
  const PlaceProfileScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bundleAsync = ref.watch(placeBundleProvider(slug));

    return Scaffold(
      body: AmbientBackdrop(
        child: bundleAsync.when(
          data: (bundle) => _PlaceBody(bundle: bundle),
          loading: () => const Center(child: CircularProgressIndicator(color: AppColors.antiqueGold)),
          error: (err, _) => SafeArea(
            child: StatePanel(
              icon: Icons.error_outline_rounded,
              title: 'Place unavailable',
              message: formatApiError(err),
              actionLabel: 'Retry',
              onAction: () => ref.invalidate(placeBundleProvider(slug)),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaceBody extends ConsumerWidget {
  const _PlaceBody({required this.bundle});

  final PlaceBundleDto bundle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = bundle.place;
    final cond = bundle.conditionRecord;
    final condStatus = cond?.status ?? ConditionStatus.unknown;
    final condColor = HeritageLabels.conditionColor(condStatus);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          backgroundColor: AppColors.midnightInk,
          actions: [
            IconButton(
              tooltip: 'Save place',
              icon: const Icon(Icons.bookmark_add_outlined),
              onPressed: () async {
                try {
                  await ref.read(journeyRepoProvider).saveDiscovery(
                        targetType: TargetEntityType.place,
                        targetId: p.id!,
                      );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Saved ${p.name} to your collections.')),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(formatApiError(e))),
                    );
                  }
                }
              },
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: 'place-hero-${p.slug}',
                  child: HeritageImage(url: p.coverImageUrl, fit: BoxFit.cover),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x550B0B14),
                        Colors.transparent,
                        Color(0xE80B0B14),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          StatusBadgeChip(
                            label: HeritageLabels.conditionText(condStatus),
                            color: condColor,
                          ),
                          StatusBadgeChip(
                            label: p.yearBuiltLabel,
                            color: AppColors.antiqueGold,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(p.name, style: Theme.of(context).textTheme.displayMedium),
                      const SizedBox(height: 2),
                      Text(
                        '${p.areaName} • ${HeritageLabels.formatDistance(bundle.distanceMeters)}',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Primary actions: Time Camera + Past vs Present
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.antiqueGold,
                        foregroundColor: AppColors.midnightInk,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => context.push('/camera/${p.slug}'),
                      icon: const Icon(Icons.camera_enhance_rounded, size: 18),
                      label: const Text('Time Camera'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.parchment,
                        side: BorderSide(color: AppColors.antiqueGold.withValues(alpha: 0.6)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => context.push('/comparison/${p.slug}'),
                      icon: const Icon(Icons.compare_rounded, size: 18),
                      label: const Text('Past / Present'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Footsteps AI Guide + Navigate row
              Row(
                children: [
                  Expanded(
                    child: GlassSurface(
                      borderColor: AppColors.electricViolet.withValues(alpha: 0.5),
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                      onTap: () => FootstepsGuideSheet.show(
                        context,
                        placeId: p.id!,
                        placeName: p.name,
                        placeSlug: p.slug,
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.auto_awesome_rounded,
                              size: 16, color: AppColors.softCyan),
                          SizedBox(width: 6),
                          Text('Ask Footsteps AI',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GlassSurface(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                      onTap: () => context.push(
                        '/navigate?lat=${p.latitude}&lng=${p.longitude}&name=${Uri.encodeComponent(p.name)}',
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.directions_walk_rounded,
                              size: 16, color: AppColors.antiqueGold),
                          SizedBox(width: 6),
                          Text('Navigate',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),
              Text(p.summary, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 18),

              // Four Discovery Layers
              Text('Four Discovery Layers', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.55,
                children: [
                  _LayerTile(
                    title: 'TIME',
                    subtitle: '${bundle.assets.length} photos • Timeline',
                    color: AppColors.layerTime,
                    icon: Icons.history_rounded,
                    onTap: () => context.push('/timeline/${p.slug}'),
                  ),
                  _LayerTile(
                    title: 'STORIES',
                    subtitle: '${bundle.stories.length} narratives',
                    color: AppColors.layerStories,
                    icon: Icons.auto_stories_rounded,
                    onTap: () => bundle.stories.isNotEmpty
                        ? context.push('/story/${bundle.stories.first.id}')
                        : context.push('/stories'),
                  ),
                  _LayerTile(
                    title: 'MEMORIES',
                    subtitle: '${bundle.approvedMemories.length} approved notes',
                    color: AppColors.layerMemories,
                    icon: Icons.forum_rounded,
                    onTap: () => context.push('/memories/${p.slug}'),
                  ),
                  _LayerTile(
                    title: 'HIDDEN DETAILS',
                    subtitle: '${bundle.hiddenDetails.length} annotated points',
                    color: AppColors.layerHidden,
                    icon: Icons.zoom_in_rounded,
                    onTap: () => context.push('/hidden/${p.slug}'),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              // Sourced Condition Card
              GlassSurface(
                borderColor: condColor.withValues(alpha: 0.45),
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Preservation Condition',
                            style: Theme.of(context).textTheme.titleMedium),
                        StatusBadgeChip(
                          label: HeritageLabels.conditionText(condStatus),
                          color: condColor,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cond?.summary ??
                          'No cited official condition assessment recorded yet. Status defaults to Unknown.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Source: ${cond?.sourceName ?? "None"} • ${cond?.assessedDate ?? "Unassessed"}',
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(color: AppColors.antiqueGold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        FilledButton.tonalIcon(
                          onPressed: () => context.push('/condition/${p.slug}'),
                          icon: const Icon(Icons.report_problem_outlined, size: 16),
                          label: const Text('Report Issue & Advisories'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              // Chronological photo strip
              if (bundle.assets.isNotEmpty) ...[
                Text('Historical Photo Series',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                SizedBox(
                  height: 165,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: bundle.assets.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, i) {
                      final a = bundle.assets[i];
                      return SizedBox(
                        width: 190,
                        child: GlassSurface(
                          onTap: () => context.push('/comparison/${p.slug}'),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HeritageImage(
                                url: a.thumbnailUrl,
                                height: 102,
                                width: 190,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(AppRadii.md),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      a.yearLabel,
                                      style: const TextStyle(
                                        color: AppColors.antiqueGold,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                    Text(
                                      HeritageLabels.assetBadgeText(a.assetBadge),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context).textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Source metadata
              GlassSurface(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Provenance & Practical Info',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 6),
                    if (p.openingInfo != null)
                      Text('Visiting: ${p.openingInfo}',
                          style: Theme.of(context).textTheme.bodyMedium),
                    if (p.accessibilityNotes != null) ...[
                      const SizedBox(height: 4),
                      Text('Accessibility: ${p.accessibilityNotes}',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                    if (p.hazards != null) ...[
                      const SizedBox(height: 4),
                      Text('Hazards: ${p.hazards}',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        TextButton.icon(
                          onPressed: () => EmergencyActions.openExternalUrl(context, p.sourceUrl),
                          icon: const Icon(Icons.open_in_new_rounded, size: 15),
                          label: const Text('Open Source'),
                        ),
                        TextButton.icon(
                          onPressed: () => context.push('/authenticity?placeId=${p.id}'),
                          icon: const Icon(Icons.verified_outlined, size: 15),
                          label: const Text('Authenticity Center'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _LayerTile extends StatelessWidget {
  const _LayerTile({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TactilePress(
      semanticLabel: '$title layer',
      onTap: onTap,
      child: GlassSurface(
        borderColor: color.withValues(alpha: 0.45),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 22),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
