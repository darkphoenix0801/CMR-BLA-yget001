import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/map_service.dart';
import '../services/routing_service.dart';

class MapEndpoint extends Endpoint {
  Future<List<MapMarkerDto>> getMapMarkers(
    Session session, {
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    required List<String> layers,
    double zoom = 12,
    int? limit,
  }) async {
    RateLimiter.check(
      bucket: 'map_markers',
      actorKey: AuthHelper.actorKey(session),
      maxRequests: 80,
      window: const Duration(minutes: 1),
    );
    Validators.requireCoordinates(minLat, minLng);
    Validators.requireCoordinates(maxLat, maxLng);
    return MapService.getMarkers(
      session,
      minLat: minLat <= maxLat ? minLat : maxLat,
      maxLat: maxLat >= minLat ? maxLat : minLat,
      minLng: minLng <= maxLng ? minLng : maxLng,
      maxLng: maxLng >= minLng ? maxLng : minLng,
      layers: layers,
      limit: Validators.clampLimit(limit, fallback: 50, max: 100),
    );
  }

  Future<RouteResultDto> getRoute(
    Session session, {
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required String mode,
  }) async {
    RateLimiter.check(
      bucket: 'routing',
      actorKey: AuthHelper.actorKey(session),
      maxRequests: 25,
      window: const Duration(minutes: 1),
    );
    Validators.requireCoordinates(originLat, originLng);
    Validators.requireCoordinates(destLat, destLng);
    return RoutingService.getRoute(
      session,
      originLat: originLat,
      originLng: originLng,
      destLat: destLat,
      destLng: destLng,
      mode: mode,
    );
  }
}
