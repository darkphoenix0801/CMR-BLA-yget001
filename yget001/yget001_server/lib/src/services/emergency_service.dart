import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../core/geo_utils.dart';
import '../generated/protocol.dart';

/// Backend-mediated Overpass API client with PostgreSQL caching (`emergency_cache`).
/// Never returns fake emergency facilities if Overpass fails or returns empty.
class EmergencyService {
  EmergencyService._();

  static const String _attribution = 'Data from OpenStreetMap contributors';
  static const String _disclaimer =
      'This tool is an informational aid only, not a replacement for official emergency dispatch. Always dial 112 in life-threatening emergencies.';

  static String get _overpassEndpoint =>
      Platform.environment['OVERPASS_URL'] ??
      'https://overpass-api.de/api/interpreter';

  static List<EmergencyNumberDto> getEmergencyNumbers() {
    return [
      EmergencyNumberDto(
        label: 'National Emergency',
        number: '112',
        description: 'Single pan-India emergency response (Police, Fire, Medical)',
        verifiedNote: 'Re-verify locally before production release.',
      ),
      EmergencyNumberDto(
        label: 'Police',
        number: '100',
        description: 'Local police control room',
        verifiedNote: 'Standard India helpline; 112 also connects.',
      ),
      EmergencyNumberDto(
        label: 'Fire',
        number: '101',
        description: 'Fire & rescue services',
        verifiedNote: 'Standard India helpline; 112 also connects.',
      ),
      EmergencyNumberDto(
        label: 'Ambulance / Medical',
        number: '108',
        description: 'Emergency medical & ambulance service (102 for maternal/basic)',
        verifiedNote: 'Verify Telangana state 108/102 dispatch locally.',
      ),
    ];
  }

  static Future<EmergencyResponseDto> getNearbyServices(
    Session session, {
    required double lat,
    required double lng,
    int radiusMeters = 3500,
    List<String>? types,
  }) async {
    final safeRadius = radiusMeters.clamp(500, 10000);
    final allowedTypes = {'hospital', 'clinic', 'pharmacy', 'police', 'fire_station'};
    final selectedTypes = (types == null || types.isEmpty)
        ? allowedTypes.toList()
        : types.where((t) => allowedTypes.contains(t)).toList();
    if (selectedTypes.isEmpty) {
      selectedTypes.addAll(allowedTypes);
    }
    selectedTypes.sort();

    // Round coords (~100 m grid) so nearby requests share cache cleanly.
    final keyLat = lat.toStringAsFixed(3);
    final keyLng = lng.toStringAsFixed(3);
    final cacheKey = 'emg:$keyLat:$keyLng:$safeRadius:${selectedTypes.join(',')}';

    final now = DateTime.now().toUtc();
    final cached = await EmergencyCache.db.findFirstRow(
      session,
      where: (t) => t.queryKey.equals(cacheKey),
    );

    if (cached != null && cached.expiresAt.isAfter(now)) {
      return _decodeCache(cached, isCached: true);
    }

    try {
      final regex = selectedTypes.join('|');
      final query = '''
[out:json][timeout:12];
(
  node["amenity"~"^($regex)\$"](around:$safeRadius,$lat,$lng);
  way["amenity"~"^($regex)\$"](around:$safeRadius,$lat,$lng);
);
out center 40;
''';
      final response = await http
          .post(
            Uri.parse(_overpassEndpoint),
            headers: {
              'Content-Type': 'application/x-www-form-urlencoded',
              'User-Agent': 'FootstepsOfTimeApp/1.0 (Heritage Civic Prototype)',
            },
            body: 'data=${Uri.encodeQueryComponent(query)}',
          )
          .timeout(const Duration(seconds: 12));

      if (response.statusCode != 200) {
        if (cached != null) {
          return _decodeCache(
            cached,
            isCached: true,
            errorMessage:
                'Live Overpass lookup returned HTTP ${response.statusCode}; showing last cached results.',
          );
        }
        return EmergencyResponseDto(
          services: [],
          attribution: _attribution,
          lastUpdated: now,
          isCached: false,
          disclaimer: _disclaimer,
          errorMessage:
              'Live emergency directory unavailable (HTTP ${response.statusCode}). Use quick-dial buttons above.',
        );
      }

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final elements = (body['elements'] as List<dynamic>? ?? []);
      final services = <EmergencyServiceDto>[];

      for (final raw in elements) {
        final el = raw as Map<String, dynamic>;
        final tags = (el['tags'] as Map<String, dynamic>?) ?? {};
        final amenity = tags['amenity']?.toString();
        if (amenity == null || !allowedTypes.contains(amenity)) continue;

        final elLat = (el['lat'] as num?)?.toDouble() ??
            ((el['center'] as Map<String, dynamic>?)?['lat'] as num?)?.toDouble();
        final elLng = (el['lon'] as num?)?.toDouble() ??
            ((el['center'] as Map<String, dynamic>?)?['lon'] as num?)?.toDouble();
        if (elLat == null || elLng == null) continue;

        final dist = GeoUtils.haversineMeters(lat, lng, elLat, elLng);
        final name = tags['name']?.toString().trim();
        final addressParts = [
          tags['addr:street']?.toString(),
          tags['addr:suburb']?.toString(),
          tags['addr:city']?.toString(),
        ].whereType<String>().where((s) => s.trim().isNotEmpty).toList();

        services.add(
          EmergencyServiceDto(
            osmId: '${el['type']}/${el['id']}',
            name: (name == null || name.isEmpty)
                ? 'Unnamed ${amenity.replaceAll('_', ' ')}'
                : name,
            amenityType: amenity,
            latitude: elLat,
            longitude: elLng,
            distanceMeters: dist,
            estimatedMinutes: GeoUtils.estimateMinutes(dist, driving: true),
            phone: tags['phone']?.toString() ?? tags['contact:phone']?.toString(),
            address: addressParts.isEmpty ? null : addressParts.join(', '),
          ),
        );
      }

      services.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
      final top = services.take(30).toList();
      final encoded = jsonEncode(
        top
            .map(
              (s) => {
                'osmId': s.osmId,
                'name': s.name,
                'amenityType': s.amenityType,
                'latitude': s.latitude,
                'longitude': s.longitude,
                'distanceMeters': s.distanceMeters,
                'estimatedMinutes': s.estimatedMinutes,
                'phone': s.phone,
                'address': s.address,
              },
            )
            .toList(),
      );

      final expiry = now.add(const Duration(hours: 6));
      if (cached != null) {
        await EmergencyCache.db.updateRow(
          session,
          cached.copyWith(resultsJson: encoded, fetchedAt: now, expiresAt: expiry),
        );
      } else {
        await EmergencyCache.db.insertRow(
          session,
          EmergencyCache(
            queryKey: cacheKey,
            resultsJson: encoded,
            fetchedAt: now,
            expiresAt: expiry,
          ),
        );
      }

      return EmergencyResponseDto(
        services: top,
        attribution: _attribution,
        lastUpdated: now,
        isCached: false,
        disclaimer: _disclaimer,
      );
    } catch (e) {
      session.log('Overpass emergency query failed: $e', level: LogLevel.warning);
      if (cached != null) {
        return _decodeCache(
          cached,
          isCached: true,
          errorMessage:
              'Live lookup timed out or is offline; showing last cached OpenStreetMap data.',
        );
      }
      return EmergencyResponseDto(
        services: [],
        attribution: _attribution,
        lastUpdated: now,
        isCached: false,
        disclaimer: _disclaimer,
        errorMessage:
            'Could not reach OpenStreetMap Overpass right now. No cached data available yet — use quick-dial numbers above.',
      );
    }
  }

  static EmergencyResponseDto _decodeCache(
    EmergencyCache cached, {
    required bool isCached,
    String? errorMessage,
  }) {
    final decoded = (jsonDecode(cached.resultsJson) as List<dynamic>)
        .map((raw) {
          final m = raw as Map<String, dynamic>;
          return EmergencyServiceDto(
            osmId: m['osmId'] as String,
            name: m['name'] as String,
            amenityType: m['amenityType'] as String,
            latitude: (m['latitude'] as num).toDouble(),
            longitude: (m['longitude'] as num).toDouble(),
            distanceMeters: (m['distanceMeters'] as num).toDouble(),
            estimatedMinutes: (m['estimatedMinutes'] as num).toInt(),
            phone: m['phone'] as String?,
            address: m['address'] as String?,
          );
        })
        .toList();

    return EmergencyResponseDto(
      services: decoded,
      attribution: _attribution,
      lastUpdated: cached.fetchedAt,
      isCached: isCached,
      disclaimer: _disclaimer,
      errorMessage: errorMessage,
    );
  }
}
