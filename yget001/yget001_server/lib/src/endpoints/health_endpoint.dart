import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/guide_service.dart';

class HealthEndpoint extends Endpoint {
  Future<AppHealthStatus> ping(Session session) async {
    final count = await Place.db.count(session);
    return AppHealthStatus(
      status: 'ok',
      service: 'Footsteps of Time API (Serverpod 4.2.0)',
      timestamp: DateTime.now().toUtc(),
      placeCount: count,
      aiConfigured: GuideService.isAiConfigured,
    );
  }
}
