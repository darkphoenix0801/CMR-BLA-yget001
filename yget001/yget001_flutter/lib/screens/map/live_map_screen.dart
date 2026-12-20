import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/map/heritage_map_tile_layer.dart';
import '../emergency/nearby_help_sheet.dart';

/// Screen 4: Live Explore Map — OpenStreetMap tiles (Heritage Atlas palettes),
/// live blue-dot position + accuracy ring, layer toggles (Heritage, Hidden, Emergency, Pins),
/// and frosted bottom preview sheet.
class LiveMapScreen extends ConsumerStatefulWidget {
  const LiveMapScreen({super.key});

  @override
  ConsumerState<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends ConsumerState<LiveMapScreen> {
  final _mapCtrl = MapController();
  final Set<String> _layers = {'heritage', 'hidden', 'pins'};
  List<MapMarkerDto> _markers = [];
  bool _loading = false;
  String? _error;
  MapMarkerDto? _selected;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchMarkers());
  }

  Future<void> _fetchMarkers() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final loc = await ref.read(currentLocationProvider.future);
      final markers = await ref
          .read(mapEmergencyRepoProvider)
          .getMapMarkers(
            minLat: loc.latitude - 0.14,
            maxLat: loc.latitude + 0.14,
            minLng: loc.longitude - 0.16,
            maxLng: loc.longitude + 0.16,
            layers: _layers.toList(),
          );
      if (mounted) {
        setState(() {
          _markers = markers;
          if (_selected != null &&
              !markers.any(
                (m) => m.id == _selected!.id && m.layer == _selected!.layer,
              )) {
            _selected = null;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = formatApiError(e));
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Color _markerColor(String layer) => switch (layer) {
    'heritage' => AppColors.antiqueGold,
    'hidden' => AppColors.softCyan,
    'emergency' => AppColors.rescueRed,
    'pins' => AppColors.electricViolet,
    _ => AppColors.parchment,
  };

  IconData _markerIcon(String layer) => switch (layer) {
    'heritage' => Icons.account_balance_rounded,
    'hidden' => Icons.visibility_rounded,
    'emergency' => Icons.local_hospital_rounded,
    'pins' => Icons.push_pin_rounded,
    _ => Icons.place_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final locAsync = ref.watch(currentLocationProvider);
    final settings = ref.watch(appSettingsProvider);
    final loc = locAsync.valueOrNull;
    final center = LatLng(
      loc?.latitude ?? AppConfig.defaultLat,
      loc?.longitude ?? AppConfig.defaultLng,
    );

    return Scaffold(
      backgroundColor: settings.mapStyle == 'parchment'
          ? const Color(0xFFE5D2A7)
          : settings.mapStyle == 'classic'
          ? const Color(0xFFF2EFE9)
          : const Color(0xFF1E2327),
      body: Stack(
        children: [
          // OpenStreetMap tile map styled with the active Heritage Atlas palette
          FlutterMap(
            mapController: _mapCtrl,
            options: MapOptions(
              initialCenter: center,
              initialZoom: 12.2,
              minZoom: 5,
              maxZoom: 18,
              onTap: (_, _) => setState(() => _selected = null),
            ),
            children: [
              HeritageMapTileLayer(style: settings.mapStyle),
              if (loc != null && loc.accuracyMeters != null)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: center,
                      radius: loc.accuracyMeters!.clamp(20.0, 200.0),
                      useRadiusInMeter: true,
                      color: AppColors.softCyan.withValues(alpha: 0.14),
                      borderColor: AppColors.softCyan.withValues(alpha: 0.5),
                      borderStrokeWidth: 1.5,
                    ),
                  ],
                ),
              MarkerLayer(
                markers: [
                  // Blue-dot user position
                  Marker(
                    point: center,
                    width: 24,
                    height: 24,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.softCyan,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.softCyan.withValues(alpha: 0.6),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
                  ),
                  ..._markers.map(
                    (m) => Marker(
                      point: LatLng(m.latitude, m.longitude),
                      width: 44,
                      height: 44,
                      child: Semantics(
                        button: true,
                        label: '${m.title}, ${m.layer} layer',
                        child: GestureDetector(
                          onTap: () => setState(() => _selected = m),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.midnightInk.withValues(
                                alpha: 0.86,
                              ),
                              border: Border.all(
                                color: _markerColor(m.layer),
                                width: _selected?.id == m.id ? 3 : 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _markerColor(
                                    m.layer,
                                  ).withValues(alpha: 0.45),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: Icon(
                              _markerIcon(m.layer),
                              color: _markerColor(m.layer),
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              RichAttributionWidget(
                attributions: [TextSourceAttribution(AppConfig.osmAttribution)],
              ),
            ],
          ),

          // Top layer toggle strip
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GlassSurface(
                    enableBlur: !ref.watch(appSettingsProvider).reduceEffects,
                    blurSigma: 14,
                    borderRadius: AppRadii.pillBorder,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _LayerFilterChip(
                            label: 'Heritage',
                            color: AppColors.antiqueGold,
                            active: _layers.contains('heritage'),
                            onTap: () {
                              setState(() {
                                _layers.contains('heritage')
                                    ? _layers.remove('heritage')
                                    : _layers.add('heritage');
                              });
                              _fetchMarkers();
                            },
                          ),
                          const SizedBox(width: 6),
                          _LayerFilterChip(
                            label: 'Hidden',
                            color: AppColors.softCyan,
                            active: _layers.contains('hidden'),
                            onTap: () {
                              setState(() {
                                _layers.contains('hidden')
                                    ? _layers.remove('hidden')
                                    : _layers.add('hidden');
                              });
                              _fetchMarkers();
                            },
                          ),
                          const SizedBox(width: 6),
                          _LayerFilterChip(
                            label: 'Pins',
                            color: AppColors.electricViolet,
                            active: _layers.contains('pins'),
                            onTap: () {
                              setState(() {
                                _layers.contains('pins')
                                    ? _layers.remove('pins')
                                    : _layers.add('pins');
                              });
                              _fetchMarkers();
                            },
                          ),
                          const SizedBox(width: 6),
                          _LayerFilterChip(
                            label: 'Emergency',
                            color: AppColors.rescueRed,
                            active: _layers.contains('emergency'),
                            onTap: () {
                              setState(() {
                                _layers.contains('emergency')
                                    ? _layers.remove('emergency')
                                    : _layers.add('emergency');
                              });
                              _fetchMarkers();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 8),
                    GlassSurface(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Text(
                        _error!,
                        style: const TextStyle(
                          color: AppColors.statusNeedsAttention,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                  if (_loading)
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: LinearProgressIndicator(
                        color: AppColors.antiqueGold,
                        minHeight: 2,
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Right circular map controls
          Positioned(
            right: 12,
            bottom: _selected != null ? 240 : 120,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: 'map-sos',
                  tooltip: 'Nearby emergency help',
                  backgroundColor: AppColors.rescueRed,
                  onPressed: () => NearbyHelpSheet.show(context),
                  child: const Icon(
                    Icons.emergency_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'map-style',
                  tooltip:
                      'Switch map color (${AppConfig.mapStyleLabel(settings.mapStyle)})',
                  backgroundColor: AppColors.obsidian,
                  onPressed: () {
                    final next = AppConfig.nextMapStyle(settings.mapStyle);
                    ref.read(appSettingsProvider.notifier).setMapStyle(next);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          duration: const Duration(seconds: 2),
                          content: Text(
                            'Map color: ${AppConfig.mapStyleLabel(next)}',
                          ),
                        ),
                      );
                  },
                  child: const Icon(
                    Icons.palette_outlined,
                    color: AppColors.parchment,
                  ),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'map-pin',
                  tooltip: 'Mark unknown place',
                  backgroundColor: AppColors.obsidian,
                  onPressed: () => context.push('/add-pin'),
                  child: const Icon(
                    Icons.add_location_alt_outlined,
                    color: AppColors.softCyan,
                  ),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'map-center',
                  tooltip: 'Center on my location',
                  backgroundColor: AppColors.obsidian,
                  onPressed: () => _mapCtrl.move(center, 13.0),
                  child: const Icon(
                    Icons.my_location_rounded,
                    color: AppColors.antiqueGold,
                  ),
                ),
              ],
            ),
          ),

          // Selected marker frosted bottom sheet
          if (_selected != null)
            Positioned(
              left: 12,
              right: 12,
              bottom: 102,
              child: GlassSurface(
                enableBlur: !ref.watch(appSettingsProvider).reduceEffects,
                blurSigma: 16,
                padding: const EdgeInsets.all(14),
                borderRadius: AppRadii.lgBorder,
                borderColor: _markerColor(
                  _selected!.layer,
                ).withValues(alpha: 0.5),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _selected!.title,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        if (_selected!.conditionStatus != null)
                          StatusBadgeChip(
                            label: HeritageLabels.conditionText(
                              _selected!.conditionStatus!,
                            ),
                            color: HeritageLabels.conditionColor(
                              _selected!.conditionStatus!,
                            ),
                            compact: true,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_selected!.subtitle} • ${_selected!.sourceLabel}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => context.push(
                              '/navigate?lat=${_selected!.latitude}&lng=${_selected!.longitude}&name=${Uri.encodeComponent(_selected!.title)}',
                            ),
                            icon: const Icon(
                              Icons.directions_walk_rounded,
                              size: 17,
                            ),
                            label: const Text('Navigate'),
                          ),
                        ),
                        if (_selected!.slug != null) ...[
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  context.push('/place/${_selected!.slug}'),
                              child: const Text('Open Profile'),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LayerFilterChip extends StatelessWidget {
  const _LayerFilterChip({
    required this.label,
    required this.color,
    required this.active,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active ? color.withValues(alpha: 0.24) : Colors.transparent,
          borderRadius: AppRadii.pillBorder,
          border: Border.all(
            color: active ? color : Colors.white.withValues(alpha: 0.2),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? AppColors.textPrimary : AppColors.textSecondary,
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
