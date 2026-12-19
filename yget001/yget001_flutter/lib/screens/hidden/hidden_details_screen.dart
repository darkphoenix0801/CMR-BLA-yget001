import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../services/emergency_actions.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/images/heritage_image.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 15: Hidden Details Explorer — Annotated image with numbered normalized x/y
/// glass markers. Tapping any marker reveals title, context, and source.
class HiddenDetailsScreen extends ConsumerStatefulWidget {
  const HiddenDetailsScreen({super.key, required this.slug});

  final String slug;

  @override
  ConsumerState<HiddenDetailsScreen> createState() => _HiddenDetailsScreenState();
}

class _HiddenDetailsScreenState extends ConsumerState<HiddenDetailsScreen> {
  int _selectedIdx = 0;

  @override
  Widget build(BuildContext context) {
    final bundleAsync = ref.watch(placeBundleProvider(widget.slug));

    return Scaffold(
      appBar: AppBar(title: const Text('Hidden Details Explorer')),
      body: AmbientBackdrop(
        child: bundleAsync.when(
          data: (bundle) {
            final details = bundle.hiddenDetails;
            if (details.isEmpty) {
              return const StatePanel(
                icon: Icons.zoom_in_rounded,
                title: 'No hidden details annotated yet',
                message: 'Check back as verified architectural notes are published.',
              );
            }
            final active = details[_selectedIdx.clamp(0, details.length - 1)];
            final bgUrl = active.imageUrl ?? bundle.place.coverImageUrl;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(bundle.place.name,
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text('Tap any numbered cyan pin to reveal overlooked features.',
                    style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 12),
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return ClipRRect(
                        borderRadius: AppRadii.lgBorder,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            HeritageImage(url: bgUrl, fit: BoxFit.cover),
                            ...details.asMap().entries.map((entry) {
                              final i = entry.key;
                              final d = entry.value;
                              final selected = i == _selectedIdx;
                              return Positioned(
                                left: (constraints.maxWidth * d.normalizedX - 18)
                                    .clamp(4.0, constraints.maxWidth - 40.0),
                                top: (constraints.maxHeight * d.normalizedY - 18)
                                    .clamp(4.0, constraints.maxHeight - 40.0),
                                child: Semantics(
                                  button: true,
                                  label: 'Hidden detail ${d.number}: ${d.title}',
                                  child: GestureDetector(
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      setState(() => _selectedIdx = i);
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      width: selected ? 40 : 34,
                                      height: selected ? 40 : 34,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: selected
                                            ? AppColors.softCyan
                                            : AppColors.midnightInk.withValues(alpha: 0.78),
                                        border: Border.all(
                                          color: AppColors.softCyan,
                                          width: 2,
                                        ),
                                      ),
                                      child: Text(
                                        '${d.number}',
                                        style: TextStyle(
                                          color: selected
                                              ? AppColors.midnightInk
                                              : AppColors.softCyan,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                GlassSurface(
                  borderColor: AppColors.softCyan.withValues(alpha: 0.45),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StatusBadgeChip(
                        label: HeritageLabels.verificationText(active.verificationLabel),
                        color: AppColors.softCyan,
                        compact: true,
                      ),
                      const SizedBox(height: 8),
                      Text('${active.number}. ${active.title}',
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 6),
                      Text(active.description,
                          style: Theme.of(context).textTheme.bodyLarge),
                      const SizedBox(height: 8),
                      Text(active.historicalContext,
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () =>
                            EmergencyActions.openExternalUrl(context, active.sourceUrl),
                        icon: const Icon(Icons.open_in_new_rounded, size: 15),
                        label: Text(active.sourceName),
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
            title: 'Could not load hidden details',
            message: formatApiError(err),
          ),
        ),
      ),
    );
  }
}
