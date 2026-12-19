import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'condition_service.dart';
import 'emergency_service.dart';

class MapService {
  MapService._();

  static Future<List<MapMarkerDto>> getMarkers(
    Session session, {
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    required List<String> layers,
    required int limit,
  }) async {
    final enabled = layers.isEmpty
        ? {'heritage', 'hidden', 'pins'}
        : layers.map((e) => e.toLowerCase()).toSet();
    final markers = <MapMarkerDto>[];

    if (enabled.contains('heritage') || enabled.contains('hidden')) {
      final places = await Place.db.find(
        session,
        where: (t) => t.isApproved.equals(true),
      );
      for (final p in places) {
        if (p.latitude < minLat ||
            p.latitude > maxLat ||
            p.longitude < minLng ||
            p.longitude > maxLng) {
          continue;
        }
        final isHidden = p.isHiddenOrLesserKnown;
        if (isHidden && !enabled.contains('hidden')) continue;
        if (!isHidden && !enabled.contains('heritage')) continue;
        final cond = await ConditionService.getCurrentRecord(session, p.id!);
        markers.add(
          MapMarkerDto(
            id: 'place-${p.id}',
            entityId: p.id,
            layer: isHidden ? 'hidden' : 'heritage',
            title: p.name,
            subtitle: '${p.era} • ${p.yearBuiltLabel}',
            latitude: p.latitude,
            longitude: p.longitude,
            conditionStatus: cond?.status ?? ConditionStatus.unknown,
            slug: p.slug,
            sourceLabel: p.sourceName,
            isVerified: p.verificationLabel ==
                VerificationLabel.verifiedHistoricalRecord,
          ),
        );
      }
    }

    if (enabled.contains('pins')) {
      final pins = await PlacePin.db.find(
        session,
        where: (t) => t.moderationStatus.equals(ModerationStatus.approved),
        limit: limit,
      );
      for (final pin in pins) {
        if (pin.latitude < minLat ||
            pin.latitude > maxLat ||
            pin.longitude < minLng ||
            pin.longitude > maxLng) {
          continue;
        }
        markers.add(
          MapMarkerDto(
            id: 'pin-${pin.id}',
            entityId: pin.id,
            layer: 'pins',
            title: pin.name,
            subtitle: pin.category,
            latitude: pin.latitude,
            longitude: pin.longitude,
            sourceLabel: pin.sourceType == PlacePinSourceType.osm
                ? 'OpenStreetMap (Unverified)'
                : 'Approved Community Pin',
            isVerified: false,
          ),
        );
      }
    }

    if (enabled.contains('emergency')) {
      final centerLat = (minLat + maxLat) / 2;
      final centerLng = (minLng + maxLng) / 2;
      final resp = await EmergencyService.getNearbyServices(
        session,
        lat: centerLat,
        lng: centerLng,
        radiusMeters: 4000,
      );
      for (final s in resp.services.take(15)) {
        markers.add(
          MapMarkerDto(
            id: 'emg-${s.osmId}',
            layer: 'emergency',
            title: s.name,
            subtitle: s.amenityType.replaceAll('_', ' '),
            latitude: s.latitude,
            longitude: s.longitude,
            sourceLabel: resp.attribution,
            isVerified: true,
          ),
        );
      }
    }

    return markers.take(limit).toList();
  }
}
