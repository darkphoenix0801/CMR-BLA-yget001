import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../services/emergency_actions.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 10: Chronological Timeline — Sourced events with optional photo & citations.
class TimelineScreen extends ConsumerWidget {
  const TimelineScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bundleAsync = ref.watch(placeBundleProvider(slug));
    return Scaffold(
      appBar: AppBar(title: const Text('Transformation Timeline')),
      body: AmbientBackdrop(
        child: bundleAsync.when(
          data: (bundle) {
            final events = bundle.timelineEvents;
            if (events.isEmpty) {
              return const StatePanel(
                icon: Icons.timeline_rounded,
                title: 'No timeline records yet',
                message: 'Verified historical events will appear here.',
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: events.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, i) {
                final e = events[i];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 68,
                      child: Column(
                        children: [
                          Text(
                            e.yearLabel,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.antiqueGold,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                          if (e.isApproximate)
                            Text('approx.', style: Theme.of(context).textTheme.labelSmall),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GlassSurface(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (e.imageUrl != null) ...[
                              HeritageImage(
                                url: e.imageUrl!,
                                height: 130,
                                width: double.infinity,
                                borderRadius: AppRadii.smBorder,
                              ),
                              const SizedBox(height: 8),
                            ],
                            StatusBadgeChip(
                              label: HeritageLabels.verificationText(e.verificationLabel),
                              color: AppColors.layerTime,
                              compact: true,
                            ),
                            const SizedBox(height: 6),
                            Text(e.title, style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(e.description, style: Theme.of(context).textTheme.bodyMedium),
                            TextButton.icon(
                              onPressed: () =>
                                  EmergencyActions.openExternalUrl(context, e.sourceUrl),
                              icon: const Icon(Icons.open_in_new_rounded, size: 14),
                              label: Text(e.sourceName, maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.antiqueGold),
          ),
          error: (err, _) => StatePanel(
            icon: Icons.error_outline_rounded,
            title: 'Timeline unavailable',
            message: formatApiError(err),
          ),
        ),
      ),
    );
  }
}
