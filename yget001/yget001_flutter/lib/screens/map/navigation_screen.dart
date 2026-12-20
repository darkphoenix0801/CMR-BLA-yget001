import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:yget001_client/yget001_client.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';
import '../../widgets/glass/heritage_badges.dart';
import '../../widgets/loading/state_widgets.dart';
import '../../widgets/map/heritage_map_tile_layer.dart';

/// Screen 5: Navigation Mode — Route polyline (OSRM or clearly labelled straight-line fallback),
/// walking/driving toggle, ETA, distance, and step list. No false turn-by-turn voice claim.
class NavigationScreen extends ConsumerStatefulWidget {
  const NavigationScreen({
    super.key,
    required this.destLat,
    required this.destLng,
    required this.destName,
  });

  final double destLat;
  final double destLng;
  final String destName;

  @override
  ConsumerState<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends ConsumerState<NavigationScreen> {
  String _mode = 'walking';
  RouteResultDto? _route;
  bool _loading = true;
  String? _error;
  LatLng? _origin;
  int _routeRequestId = 0;

  @override
  void initState() {
    super.initState();
    _loadRoute();
  }

  Future<void> _loadRoute() async {
    final requestId = ++_routeRequestId;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final loc = await ref.read(currentLocationProvider.future);
      final origin = LatLng(loc.latitude, loc.longitude);
      final rt = await ref
          .read(mapEmergencyRepoProvider)
          .getRoute(
            originLat: loc.latitude,
            originLng: loc.longitude,
            destLat: widget.destLat,
            destLng: widget.destLng,
            mode: _mode,
          );
      if (mounted && requestId == _routeRequestId) {
        setState(() {
          _origin = origin;
          _route = rt;
        });
      }
    } catch (e) {
      if (mounted && requestId == _routeRequestId) {
        setState(() => _error = formatApiError(e));
      }
    } finally {
      if (mounted && requestId == _routeRequestId) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mapStyle = ref.watch(appSettingsProvider).mapStyle;
    final dest = LatLng(widget.destLat, widget.destLng);
    final polylinePts = <LatLng>[];
    if (_route != null) {
      final count = math.min(
        _route!.polylineLat.length,
        _route!.polylineLng.length,
      );
      for (var i = 0; i < count; i++) {
        polylinePts.add(LatLng(_route!.polylineLat[i], _route!.polylineLng[i]));
      }
    }
    final fitCoords = <LatLng>[
      ...polylinePts,
      ?_origin,
      dest,
    ];

    return Scaffold(
      appBar: AppBar(title: Text('To ${widget.destName}')),
      body: AmbientBackdrop(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.antiqueGold),
              )
            : _error != null
            ? StatePanel(
                icon: Icons.route_outlined,
                title: 'Route unavailable',
                message: _error!,
                actionLabel: 'Retry',
                onAction: _loadRoute,
              )
            : Column(
                children: [
                  Expanded(
                    flex: 5,
                    child: FlutterMap(
                      options: MapOptions(
                        initialCenter: _origin ?? dest,
                        initialZoom: 12.6,
                        initialCameraFit:
                            fitCoords.length >= 2 &&
                                fitCoords.any(
                                  (p) =>
                                      p.latitude != fitCoords.first.latitude ||
                                      p.longitude != fitCoords.first.longitude,
                                )
                            ? CameraFit.coordinates(
                                coordinates: fitCoords,
                                padding: const EdgeInsets.all(42),
                                maxZoom: 15.5,
                              )
                            : null,
                      ),
                      children: [
                        HeritageMapTileLayer(style: mapStyle),
                        if (polylinePts.isNotEmpty)
                          PolylineLayer(
                            polylines: [
                              Polyline(
                                points: polylinePts,
                                color: _route!.isFallbackStraightLine
                                    ? AppColors.statusNeedsAttention
                                    : AppColors.antiqueGold,
                                strokeWidth: 4.5,
                              ),
                            ],
                          ),
                        MarkerLayer(
                          markers: [
                            if (_origin != null)
                              Marker(
                                point: _origin!,
                                width: 18,
                                height: 18,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.softCyan,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2.5,
                                    ),
                                  ),
                                ),
                              ),
                            Marker(
                              point: dest,
                              width: 30,
                              height: 30,
                              child: const Icon(
                                Icons.location_on_rounded,
                                color: AppColors.antiqueGold,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                        RichAttributionWidget(
                          attributions: [
                            TextSourceAttribution(AppConfig.osmAttribution),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        GlassSurface(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${HeritageLabels.formatDistance(_route!.distanceMeters)} • ${(_route!.durationSeconds / 60).ceil()} min',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.headlineMedium,
                                    ),
                                  ),
                                  if (_route!.isFallbackStraightLine)
                                    const StatusBadgeChip(
                                      label: 'Straight-line fallback',
                                      color: AppColors.statusNeedsAttention,
                                      compact: true,
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              SegmentedButton<String>(
                                segments: const [
                                  ButtonSegment(
                                    value: 'walking',
                                    icon: Icon(
                                      Icons.directions_walk_rounded,
                                      size: 16,
                                    ),
                                    label: Text('Walking'),
                                  ),
                                  ButtonSegment(
                                    value: 'driving',
                                    icon: Icon(
                                      Icons.directions_car_rounded,
                                      size: 16,
                                    ),
                                    label: Text('Driving'),
                                  ),
                                ],
                                selected: {_mode},
                                onSelectionChanged: (s) {
                                  setState(() => _mode = s.first);
                                  _loadRoute();
                                },
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _route!.sourceNotice,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Route Steps (visual guide)',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        ..._route!.steps.map(
                          (st) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: GlassSurface(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.turn_right_rounded,
                                    color: AppColors.antiqueGold,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      st.instruction,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                  ),
                                  Text(
                                    HeritageLabels.formatDistance(
                                      st.distanceMeters,
                                    ),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelSmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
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
