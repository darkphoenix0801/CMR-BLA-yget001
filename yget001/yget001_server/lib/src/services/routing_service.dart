import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../core/geo_utils.dart';
import '../generated/protocol.dart';

/// Backend-cached OSRM routing service with explicit straight-line fallback.
class RoutingService {
  RoutingService._();

  static String get _osrmBase =>
      Platform.environment['OSRM_URL'] ?? 'https://router.project-osrm.org';

  static Future<RouteResultDto> getRoute(
    Session session, {
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required String mode,
  }) async {
    final normalizedMode = mode == 'driving' ? 'driving' : 'walking';
    final profile = normalizedMode == 'driving' ? 'driving' : 'foot';

    final cacheKey =
        'rt:$normalizedMode:${originLat.toStringAsFixed(4)}:${originLng.toStringAsFixed(4)}:${destLat.toStringAsFixed(4)}:${destLng.toStringAsFixed(4)}';
    final now = DateTime.now().toUtc();

    final cached = await RouteCache.db.findFirstRow(
      session,
      where: (t) => t.cacheKey.equals(cacheKey),
    );
    if (cached != null && cached.expiresAt.isAfter(now)) {
      return _decodeRoute(cached);
    }

    try {
      final url =
          '$_osrmBase/route/v1/$profile/$originLng,$originLat;$destLng,$destLat?overview=full&geometries=geojson&steps=true';
      final response = await http
          .get(
            Uri.parse(url),
            headers: {
              'User-Agent': 'FootstepsOfTimeApp/1.0 (Heritage Civic Prototype)',
            },
          )
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        final routes = json['routes'] as List<dynamic>? ?? [];
        if (routes.isNotEmpty) {
          final route = routes.first as Map<String, dynamic>;
          final distance = (route['distance'] as num).toDouble();
          final duration = (route['duration'] as num).toDouble();
          final coords =
              ((route['geometry'] as Map<String, dynamic>)['coordinates']
                  as List<dynamic>);
          final polyLat = <double>[];
          final polyLng = <double>[];
          for (final c in coords) {
            final pair = c as List<dynamic>;
            polyLng.add((pair[0] as num).toDouble());
            polyLat.add((pair[1] as num).toDouble());
          }
          final steps = <RouteStepDto>[];
          final legs = route['legs'] as List<dynamic>? ?? [];
          for (final leg in legs) {
            final legSteps =
                (leg as Map<String, dynamic>)['steps'] as List<dynamic>? ?? [];
            for (final rawStep in legSteps) {
              final st = rawStep as Map<String, dynamic>;
              final maneuver = st['maneuver'] as Map<String, dynamic>? ?? {};
              final type = maneuver['type']?.toString() ?? 'continue';
              final mod = maneuver['modifier']?.toString() ?? '';
              final road = st['name']?.toString() ?? '';
              final instruction = [
                type.replaceAll('_', ' '),
                if (mod.isNotEmpty) mod,
                if (road.isNotEmpty) 'on $road',
              ].join(' ');
              steps.add(
                RouteStepDto(
                  instruction: instruction[0].toUpperCase() + instruction.substring(1),
                  distanceMeters: (st['distance'] as num?)?.toDouble() ?? 0,
                  durationSeconds: (st['duration'] as num?)?.toDouble() ?? 0,
                ),
              );
            }
          }

          final result = RouteResultDto(
            mode: normalizedMode,
            isFallbackStraightLine: false,
            distanceMeters: distance,
            durationSeconds: duration,
            polylineLat: polyLat,
            polylineLng: polyLng,
            steps: steps,
            sourceNotice: 'Route via OSRM (OpenStreetMap road network). Cached for fair use.',
            fetchedAt: now,
          );
          await _storeCache(session, cached, cacheKey, result, now);
          return result;
        }
      }
    } catch (e) {
      session.log('OSRM route failed, using straight-line fallback: $e',
          level: LogLevel.warning);
    }

    // Honest straight-line fallback
    final directMeters =
        GeoUtils.haversineMeters(originLat, originLng, destLat, destLng);
    final estSeconds =
        GeoUtils.estimateMinutes(directMeters, driving: normalizedMode == 'driving') *
            60.0;
    return RouteResultDto(
      mode: normalizedMode,
      isFallbackStraightLine: true,
      distanceMeters: directMeters,
      durationSeconds: estSeconds,
      polylineLat: [originLat, destLat],
      polylineLng: [originLng, destLng],
      steps: [
        RouteStepDto(
          instruction:
              'Straight-line path shown (routing server unavailable). Follow safe public roads toward destination.',
          distanceMeters: directMeters,
          durationSeconds: estSeconds,
        ),
      ],
      sourceNotice:
          'Fallback straight-line distance (OSRM demo server unreachable).',
      fetchedAt: now,
    );
  }

  static Future<void> _storeCache(
    Session session,
    RouteCache? existing,
    String key,
    RouteResultDto result,
    DateTime now,
  ) async {
    final encoded = jsonEncode({
      'mode': result.mode,
      'isFallbackStraightLine': result.isFallbackStraightLine,
      'distanceMeters': result.distanceMeters,
      'durationSeconds': result.durationSeconds,
      'polylineLat': result.polylineLat,
      'polylineLng': result.polylineLng,
      'steps': result.steps
          .map(
            (s) => {
              'instruction': s.instruction,
              'distanceMeters': s.distanceMeters,
              'durationSeconds': s.durationSeconds,
            },
          )
          .toList(),
      'sourceNotice': result.sourceNotice,
    });
    final exp = now.add(const Duration(hours: 2));
    if (existing != null) {
      await RouteCache.db.updateRow(
        session,
        existing.copyWith(routeJson: encoded, fetchedAt: now, expiresAt: exp),
      );
    } else {
      await RouteCache.db.insertRow(
        session,
        RouteCache(
          cacheKey: key,
          routeJson: encoded,
          fetchedAt: now,
          expiresAt: exp,
        ),
      );
    }
  }

  static RouteResultDto _decodeRoute(RouteCache cached) {
    final m = jsonDecode(cached.routeJson) as Map<String, dynamic>;
    return RouteResultDto(
      mode: m['mode'] as String,
      isFallbackStraightLine: m['isFallbackStraightLine'] as bool,
      distanceMeters: (m['distanceMeters'] as num).toDouble(),
      durationSeconds: (m['durationSeconds'] as num).toDouble(),
      polylineLat:
          (m['polylineLat'] as List<dynamic>).map((v) => (v as num).toDouble()).toList(),
      polylineLng:
          (m['polylineLng'] as List<dynamic>).map((v) => (v as num).toDouble()).toList(),
      steps: (m['steps'] as List<dynamic>).map((raw) {
        final s = raw as Map<String, dynamic>;
        return RouteStepDto(
          instruction: s['instruction'] as String,
          distanceMeters: (s['distanceMeters'] as num).toDouble(),
          durationSeconds: (s['durationSeconds'] as num).toDouble(),
        );
      }).toList(),
      sourceNotice: m['sourceNotice'] as String,
      fetchedAt: cached.fetchedAt,
    );
  }
}
