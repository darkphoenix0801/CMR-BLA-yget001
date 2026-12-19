import 'package:flutter/material.dart';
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

/// Screen 25: Settings, Privacy & Data Deletion.
class SettingsPrivacyScreen extends ConsumerWidget {
  const SettingsPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);
    final healthAsync = ref.watch(serverHealthProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Privacy')),
      body: AmbientBackdrop(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            GlassSurface(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Visual & Motion',
                      style: Theme.of(context).textTheme.titleMedium),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Reduce glass blur effects'),
                    subtitle: const Text(
                      'Replaces backdrop blur with solid translucent glass for mid-range Android performance.',
                    ),
                    value: settings.reduceEffects,
                    onChanged: (v) =>
                        ref.read(appSettingsProvider.notifier).setReduceEffects(v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            GlassSurface(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Server Status',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  healthAsync.when(
                    data: (h) => Text(
                      '${h.service} • ${h.placeCount} seeded places • AI live key: ${h.aiConfigured ? "enabled" : "fallback search active"}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    loading: () => const Text('Checking server…'),
                    error: (e, _) => Text(formatApiError(e),
                        style: const TextStyle(color: AppColors.statusAtRisk)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            GlassSurface(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Privacy & Permissions',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    '• Foreground location only — zero background tracking.\n'
                    '• Camera requested strictly inside Time Camera.\n'
                    '• Community & report uploads flag EXIF GPS stripping.\n'
                    '• All data sources: OpenStreetMap contributors, Wikimedia Commons, ASI / AKTC published summaries.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.statusAtRisk,
                      side: const BorderSide(color: AppColors.statusAtRisk),
                    ),
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: AppColors.obsidian,
                          title: const Text('Delete my personal data?'),
                          content: const Text(
                            'Removes your saved collections, journey progress, submitted memories, and place pins from the server.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, false),
                              child: const Text('Cancel'),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );
                      if (confirmed != true) return;
                      try {
                        await ref.read(journeyRepoProvider).deleteMyAccountData();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Personal app data deleted.')),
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
                    icon: const Icon(Icons.delete_forever_outlined, size: 18),
                    label: const Text('Delete My App Data'),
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

/// Authenticity Center — Per-asset provenance, license, author, year, and source link.
class AuthenticityCenterScreen extends ConsumerWidget {
  const AuthenticityCenterScreen({super.key, this.placeId});

  final int? placeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetsAsync = ref.watch(authenticityAssetsProvider(placeId));
    return Scaffold(
      appBar: AppBar(title: const Text('Authenticity Center')),
      body: AmbientBackdrop(
        child: assetsAsync.when(
          data: (assets) {
            if (assets.isEmpty) {
              return const StatePanel(
                icon: Icons.verified_outlined,
                title: 'No assets to display',
                message: 'Every image in Footsteps of Time carries verified provenance.',
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: assets.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final a = assets[i];
                return GlassSurface(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HeritageImage(
                            url: a.thumbnailUrl,
                            width: 82,
                            height: 82,
                            borderRadius: AppRadii.smBorder,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(a.title,
                                    style: Theme.of(context).textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text(
                                  '${a.yearLabel}${a.isApproximateDate ? " (approx.)" : ""} • ${a.license}',
                                  style: const TextStyle(
                                    color: AppColors.antiqueGold,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                StatusBadgeChip(
                                  label: HeritageLabels.assetBadgeText(a.assetBadge),
                                  color: AppColors.layerTime,
                                  compact: true,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(a.attributionText,
                          style: Theme.of(context).textTheme.bodyMedium),
                      TextButton.icon(
                        onPressed: () =>
                            EmergencyActions.openExternalUrl(context, a.sourceUrl),
                        icon: const Icon(Icons.open_in_new_rounded, size: 15),
                        label: Text('Source: ${a.sourceName}'),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.antiqueGold),
          ),
          error: (err, _) => StatePanel(
            icon: Icons.error_outline_rounded,
            title: 'Could not load attributions',
            message: formatApiError(err),
          ),
        ),
      ),
    );
  }
}
