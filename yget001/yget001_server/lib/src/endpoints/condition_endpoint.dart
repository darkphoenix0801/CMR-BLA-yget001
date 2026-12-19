import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/condition_service.dart';

class ConditionEndpoint extends Endpoint {
  Future<ConditionRecord> getConditionRecord(Session session, int placeId) {
    return ConditionService.getCurrentOrUnknown(session, placeId);
  }

  Future<List<ConditionRecord>> listConditionHistory(
    Session session,
    int placeId,
  ) {
    return ConditionService.listHistory(session, placeId);
  }

  Future<List<PreventionMeasure>> getPreventionMeasures(
    Session session,
    int placeId,
  ) {
    return ConditionService.getPreventionMeasures(session, placeId);
  }

  Future<List<VisitorAdvisoryDto>> getVisitorAdvisories(
    Session session,
    int placeId,
  ) async {
    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Place not found.');
    }
    return ConditionService.getVisitorAdvisories(place);
  }
}
