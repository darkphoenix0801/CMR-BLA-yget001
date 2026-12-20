import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 16: Journeys — Curated heritage trails & AI-planned draft walks.
class JourneysScreen extends ConsumerWidget {
  const JourneysScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final journeysAsync = ref.watch(journeysProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Heritage Journeys',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ordered walks with persisted stop progress and route links.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            journeysAsync.when(
              data: (items) {
                if (items.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: StatePanel(
                      icon: Icons.route_outlined,
                      title: 'No journeys available yet',
                      message:
                          'Use the Time Orb to plan a custom heritage walk.',
                    ),
                  );
                }
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
                  sliver: SliverList.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final j = items[i];
                      return GlassSurface(
                        onTap: () => context.push('/journey/${j.id}'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HeritageImage(
                              url: j.coverImageUrl,
                              height: 150,
                              width: double.infinity,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(AppRadii.md),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 8,
                                    children: [
                                      StatusBadgeChip(
                                        label: j.theme,
                                        color: AppColors.antiqueGold,
                                        compact: true,
                                      ),
                                      if (j.isDraft)
                                        const StatusBadgeChip(
                                          label: 'Draft walk',
                                          color: AppColors.softCyan,
                                          compact: true,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    j.title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    j.subtitle,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${j.durationMinutes} min • ${j.distanceKm.toStringAsFixed(1)} km • ${j.difficulty}',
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
                      );
                    },
                  ),
                );
              },
              loading: () => const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: SkeletonBox(height: 220),
                ),
              ),
              error: (err, _) => SliverToBoxAdapter(
                child: StatePanel(
                  icon: Icons.error_outline_rounded,
                  title: 'Could not load journeys',
                  message: formatApiError(err),
                  actionLabel: 'Retry',
                  onAction: () => ref.invalidate(journeysProvider),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Screen 17: Journey Details — Ordered stops, leg distances, explored progress.
class JourneyDetailScreen extends ConsumerStatefulWidget {
  const JourneyDetailScreen({super.key, required this.journeyId});

  final int journeyId;

  @override
  ConsumerState<JourneyDetailScreen> createState() =>
      _JourneyDetailScreenState();
}

class _JourneyDetailScreenState extends ConsumerState<JourneyDetailScreen> {
  Future<dynamic>? _detailFuture;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  @override
  void didUpdateWidget(covariant JourneyDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.journeyId != widget.journeyId) {
      _loadDetail();
    }
  }

  void _loadDetail() {
    final loc = ref.read(currentLocationProvider).valueOrNull;
    _detailFuture = ref
        .read(journeyRepoProvider)
        .getJourneyDetail(
          widget.journeyId,
          lat: loc?.latitude,
          lng: loc?.longitude,
        );
  }

  Future<void> _toggleStop(int stopId) async {
    try {
      await ref
          .read(journeyRepoProvider)
          .updateProgress(journeyId: widget.journeyId, completedStopId: stopId);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Stop progress saved.')));
        setState(_loadDetail);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(formatApiError(e))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Journey Details')),
      body: AmbientBackdrop(
        child: FutureBuilder(
          future: _detailFuture,
          builder: (context, snap) {
            if (!snap.hasData) {
              if (snap.hasError) {
                return StatePanel(
                  icon: Icons.error_outline_rounded,
                  title: 'Journey unavailable',
                  message: formatApiError(snap.error!),
                );
              }
              return const Center(
                child: CircularProgressIndicator(color: AppColors.antiqueGold),
              );
            }
            final detail = snap.data!;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  detail.journey.title,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  detail.journey.subtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                ...detail.stops.map((st) {
                  final p = st.placeSummary.place;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GlassSurface(
                      borderColor: st.isCompleted
                          ? AppColors.mutedTeal.withValues(alpha: 0.6)
                          : null,
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: st.isCompleted
                                    ? AppColors.mutedTeal
                                    : AppColors.antiqueGold,
                                child: Text(
                                  '${st.stop.stopOrder}',
                                  style: const TextStyle(
                                    color: AppColors.midnightInk,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p.name,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    if (st.distanceFromPreviousMeters != null)
                                      Text(
                                        '${HeritageLabels.formatDistance(st.distanceFromPreviousMeters)} from previous stop',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelSmall,
                                      ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Mark explored',
                                onPressed: () => _toggleStop(st.stop.id!),
                                icon: Icon(
                                  st.isCompleted
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  color: st.isCompleted
                                      ? AppColors.mutedTeal
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            st.stop.introNote,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: [
                              TextButton.icon(
                                onPressed: () =>
                                    context.push('/place/${p.slug}'),
                                icon: const Icon(
                                  Icons.open_in_new_rounded,
                                  size: 15,
                                ),
                                label: const Text('Open Profile'),
                              ),
                              TextButton.icon(
                                onPressed: () => context.push(
                                  '/navigate?lat=${p.latitude}&lng=${p.longitude}&name=${Uri.encodeComponent(p.name)}',
                                ),
                                icon: const Icon(
                                  Icons.directions_rounded,
                                  size: 15,
                                ),
                                label: const Text('Route'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}
