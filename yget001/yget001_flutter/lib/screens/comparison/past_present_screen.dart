import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 9: Past vs Present Comparison — Draggable glass-handle slider,
/// oldest-to-newest period selector with haptic ticks, editorial change notes,
/// and full provenance badges. Photographs are NEVER tinted.
class PastPresentScreen extends ConsumerStatefulWidget {
  const PastPresentScreen({super.key, required this.slug});

  final String slug;

  @override
  ConsumerState<PastPresentScreen> createState() => _PastPresentScreenState();
}

class _PastPresentScreenState extends ConsumerState<PastPresentScreen> {
  double _split = 0.5;
  int _oldIdx = 0;

  @override
  Widget build(BuildContext context) {
    final bundleAsync = ref.watch(placeBundleProvider(widget.slug));

    return Scaffold(
      appBar: AppBar(title: const Text('Past vs Present')),
      body: AmbientBackdrop(
        child: bundleAsync.when(
          data: (bundle) {
            final assets = bundle.assets;
            if (assets.isEmpty) {
              return const StatePanel(
                icon: Icons.photo_library_outlined,
                title: 'No comparison photos yet',
                message: 'Verified open-license photos have not been added for this place.',
              );
            }
            final oldAsset = assets[_oldIdx.clamp(0, assets.length - 1)];
            final newAsset = assets.last;

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                Text(bundle.place.name,
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 6),
                Text(
                  'Drag the gold glass handle to compare ${oldAsset.yearLabel} with ${newAsset.yearLabel}.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),

                // Draggable comparison viewport
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      final handleX = (width * _split).clamp(16.0, width - 16.0);
                      return GestureDetector(
                        onHorizontalDragUpdate: (details) {
                          setState(() {
                            _split = (_split + details.delta.dx / width).clamp(0.05, 0.95);
                          });
                        },
                        child: ClipRRect(
                          borderRadius: AppRadii.lgBorder,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // Present / latest image
                              HeritageImage(url: newAsset.imageUrl, fit: BoxFit.cover),
                              // Historical image clipped by split position
                              ClipRect(
                                clipper: _LeftRevealClipper(widthFraction: _split),
                                child: HeritageImage(
                                    url: oldAsset.imageUrl, fit: BoxFit.cover),
                              ),
                              // Divider & glass handle
                              Positioned(
                                left: handleX - 1,
                                top: 0,
                                bottom: 0,
                                child: Container(
                                  width: 2,
                                  color: AppColors.antiqueGold,
                                ),
                              ),
                              Positioned(
                                left: handleX - 20,
                                top: (constraints.maxHeight / 2) - 20,
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.midnightInk.withValues(alpha: 0.78),
                                    border: Border.all(
                                        color: AppColors.antiqueGold, width: 2),
                                  ),
                                  child: const Icon(
                                    Icons.drag_indicator_rounded,
                                    color: AppColors.antiqueGold,
                                    size: 20,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                child: StatusBadgeChip(
                                  label: oldAsset.yearLabel,
                                  color: AppColors.antiqueGold,
                                  compact: true,
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: StatusBadgeChip(
                                  label: newAsset.yearLabel,
                                  color: AppColors.mutedTeal,
                                  compact: true,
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
                // Oldest-to-newest glass timeline scrubber
                GlassSurface(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Period Scrubber',
                              style: Theme.of(context).textTheme.titleMedium),
                          Text(
                            oldAsset.isApproximateDate
                                ? '${oldAsset.yearLabel} (approx.)'
                                : oldAsset.yearLabel,
                            style: const TextStyle(
                              color: AppColors.antiqueGold,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 38,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: assets.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, i) {
                            final a = assets[i];
                            return ChoiceChip(
                              label: Text(a.yearLabel),
                              selected: _oldIdx == i,
                              onSelected: (_) {
                                HapticFeedback.lightImpact();
                                setState(() => _oldIdx = i);
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      StatusBadgeChip(
                        label: HeritageLabels.assetBadgeText(oldAsset.assetBadge),
                        color: AppColors.layerTime,
                        compact: true,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        oldAsset.changeNote,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        oldAsset.attributionText,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: AppColors.antiqueGold),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.antiqueGold),
          ),
          error: (err, _) => StatePanel(
            icon: Icons.error_outline_rounded,
            title: 'Comparison unavailable',
            message: formatApiError(err),
            actionLabel: 'Retry',
            onAction: () => ref.invalidate(placeBundleProvider(widget.slug)),
          ),
        ),
      ),
    );
  }
}

class _LeftRevealClipper extends CustomClipper<Rect> {
  const _LeftRevealClipper({required this.widthFraction});

  final double widthFraction;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(0, 0, size.width * widthFraction, size.height);

  @override
  bool shouldReclip(covariant _LeftRevealClipper oldClipper) =>
      oldClipper.widthFraction != widthFraction;
}
