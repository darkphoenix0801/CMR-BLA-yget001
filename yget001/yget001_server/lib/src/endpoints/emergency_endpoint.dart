import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/emergency_service.dart';

class EmergencyEndpoint extends Endpoint {
  Future<EmergencyResponseDto> getNearbyEmergencyServices(
    Session session, {
    required double lat,
    required double lng,
    int radiusMeters = 3500,
    List<String>? types,
  }) async {
    RateLimiter.check(
      bucket: 'overpass_emergency',
      actorKey: AuthHelper.actorKey(session),
      maxRequests: 15,
      window: const Duration(minutes: 1),
    );
    Validators.requireCoordinates(lat, lng);
    return EmergencyService.getNearbyServices(
      session,
      lat: lat,
      lng: lng,
      radiusMeters: radiusMeters,
      types: types,
    );
  }

  Future<List<EmergencyNumberDto>> getEmergencyNumbers(Session session) async {
    return EmergencyService.getEmergencyNumbers();
  }
}
