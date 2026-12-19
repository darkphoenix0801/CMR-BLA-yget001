import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../services/emergency_actions.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/loading/state_widgets.dart';

/// Screen 18: Nearby Help / Emergency SOS Sheet.
/// Rescue Red is reserved STRICTLY for this emergency UI.
/// Deterministic backend-cached Overpass data — NEVER AI-generated.
class NearbyHelpSheet extends ConsumerStatefulWidget {
  const NearbyHelpSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const NearbyHelpSheet(),
    );
  }

  @override
  ConsumerState<NearbyHelpSheet> createState() => _NearbyHelpSheetState();
}

class _NearbyHelpSheetState extends ConsumerState<NearbyHelpSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  static const _tabsMeta = [
    (label: 'Hospitals', types: {'hospital', 'clinic'}),
    (label: 'Police', types: {'police'}),
    (label: 'Fire', types: {'fire_station'}),
    (label: 'Pharmacy', types: {'pharmacy'}),
  ];

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: _tabsMeta.length, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final numbersAsync = ref.watch(emergencyNumbersProvider);
    final servicesAsync = ref.watch(emergencyServicesProvider);
    final loc = ref.watch(currentLocationProvider).valueOrNull;

    return DraggableScrollableSheet(
      initialChildSize: 0.82,
      minChildSize: 0.5,
      maxChildSize: 0.94,
      builder: (context, scrollCtrl) {
        return GlassSurface(
          enableBlur: !ref.watch(appSettingsProvider).reduceEffects,
          blurSigma: 20,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.lg)),
          borderColor: AppColors.rescueRed.withValues(alpha: 0.6),
          tintColor: const Color(0xD91A0D10),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.35),
                  borderRadius: AppRadii.pillBorder,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.rescueRed,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.emergency_rounded,
                          color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Nearby Help (Emergency)',
                              style: Theme.of(context).textTheme.titleLarge),
                          Text(
                            'Aid only — dial 112 in life-threatening emergencies.',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),

              // Quick-dial tiles (112 / 100 / 101 / 108)
              numbersAsync.when(
                data: (nums) => SizedBox(
                  height: 76,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: nums.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final n = nums[i];
                      return Material(
                        color: AppColors.rescueRed.withValues(alpha: 0.22),
                        borderRadius: AppRadii.mdBorder,
                        child: InkWell(
                          borderRadius: AppRadii.mdBorder,
                          onTap: () => EmergencyActions.dialNumber(n.number),
                          child: Container(
                            width: 104,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: AppRadii.mdBorder,
                              border: Border.all(
                                color: AppColors.rescueRed.withValues(alpha: 0.7),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  n.number,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  n.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                loading: () => const SizedBox(height: 76),
                error: (_, _) => const SizedBox.shrink(),
              ),

              // Share live location row
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
                        ),
                        onPressed: () => EmergencyActions.shareLocationViaSms(
                          lat: loc?.latitude ?? AppConfig.defaultLat,
                          lng: loc?.longitude ?? AppConfig.defaultLng,
                        ),
                        icon: const Icon(Icons.sms_outlined, size: 16),
                        label: const Text('Share via SMS'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
                        ),
                        onPressed: () => EmergencyActions.shareLocationViaWhatsApp(
                          lat: loc?.latitude ?? AppConfig.defaultLat,
                          lng: loc?.longitude ?? AppConfig.defaultLng,
                        ),
                        icon: const Icon(Icons.share_location_rounded, size: 16),
                        label: const Text('WhatsApp'),
                      ),
                    ),
                  ],
                ),
              ),

              TabBar(
                controller: _tabs,
                isScrollable: true,
                indicatorColor: AppColors.rescueRed,
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textSecondary,
                tabs: _tabsMeta.map((t) => Tab(text: t.label)).toList(),
              ),

              Expanded(
                child: servicesAsync.when(
                  data: (resp) {
                    final stamp = DateFormat('MMM d, HH:mm')
                        .format(resp.lastUpdated.toLocal());
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                          child: Row(
                            children: [
                              const Icon(Icons.info_outline_rounded,
                                  size: 13, color: AppColors.textSecondary),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  '${resp.attribution} • Updated $stamp${resp.isCached ? " (cached)" : ""}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (resp.errorMessage != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 4),
                            child: Text(
                              resp.errorMessage!,
                              style: const TextStyle(
                                color: AppColors.statusNeedsAttention,
                                fontSize: 11.5,
                              ),
                            ),
                          ),
                        Expanded(
                          child: TabBarView(
                            controller: _tabs,
                            children: _tabsMeta.map((meta) {
                              final filtered = resp.services
                                  .where((s) => meta.types.contains(s.amenityType))
                                  .toList();
                              if (filtered.isEmpty) {
                                return StatePanel(
                                  icon: Icons.location_searching_rounded,
                                  accentColor: AppColors.rescueRed,
                                  title: 'No ${meta.label.toLowerCase()} returned',
                                  message:
                                      'Never displaying fake facilities. Use quick-dial buttons above or refresh.',
                                  actionLabel: 'Retry',
                                  onAction: () =>
                                      ref.invalidate(emergencyServicesProvider),
                                );
                              }
                              return ListView.separated(
                                controller: scrollCtrl,
                                padding: const EdgeInsets.all(16),
                                itemCount: filtered.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 10),
                                itemBuilder: (context, i) {
                                  final s = filtered[i];
                                  return GlassSurface(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(s.name,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium),
                                              Text(
                                                '${(s.distanceMeters / 1000).toStringAsFixed(1)} km • ~${s.estimatedMinutes} min drive',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall,
                                              ),
                                              if (s.address != null)
                                                Text(s.address!,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelSmall),
                                            ],
                                          ),
                                        ),
                                        if (s.phone != null)
                                          IconButton(
                                            tooltip: 'Call facility',
                                            onPressed: () =>
                                                EmergencyActions.dialNumber(s.phone!),
                                            icon: const Icon(Icons.call_rounded,
                                                color: AppColors.mutedTeal),
                                          ),
                                        IconButton(
                                          tooltip: 'Navigate',
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            context.push(
                                              '/navigate?lat=${s.latitude}&lng=${s.longitude}&name=${Uri.encodeComponent(s.name)}',
                                            );
                                          },
                                          icon: const Icon(Icons.directions_rounded,
                                              color: AppColors.antiqueGold),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    );
                  },
                  loading: () => const Center(
                    child: CircularProgressIndicator(color: AppColors.rescueRed),
                  ),
                  error: (err, _) => StatePanel(
                    icon: Icons.cloud_off_rounded,
                    accentColor: AppColors.rescueRed,
                    title: 'Emergency directory offline',
                    message: formatApiError(err),
                    actionLabel: 'Retry',
                    onAction: () => ref.invalidate(emergencyServicesProvider),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
