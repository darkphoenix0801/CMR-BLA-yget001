import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../generated/protocol.dart';
import '../services/journey_service.dart';

class JourneyEndpoint extends Endpoint {
  Future<List<Journey>> listJourneys(
    Session session, {
    bool includeDrafts = false,
  }) {
    return JourneyService.listJourneys(
      session,
      userId: AuthHelper.currentUserId(session),
      includeDrafts: includeDrafts,
    );
  }

  Future<JourneyDetailDto> getJourneyDetail(
    Session session,
    int journeyId, {
    double? lat,
    double? lng,
  }) {
    return JourneyService.getDetail(
      session,
      journeyId,
      userId: AuthHelper.currentUserId(session),
      userLat: lat,
      userLng: lng,
    );
  }

  Future<UserProgress> updateJourneyProgress(
    Session session, {
    required int journeyId,
    int? completedStopId,
    int? currentStopOrder,
    bool? isPaused,
  }) async {
    final userId = AuthHelper.requireUserId(session);
    final journey = await Journey.db.findById(session, journeyId);
    if (journey == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Journey not found.');
    }
    final now = DateTime.now().toUtc();
    var progress = await UserProgress.db.findFirstRow(
      session,
      where: (t) =>
          t.ownerUserId.equals(userId) & t.journeyId.equals(journeyId),
    );
    if (progress == null) {
      progress = await UserProgress.db.insertRow(
        session,
        UserProgress(
          ownerUserId: userId,
          journeyId: journeyId,
          currentStopOrder: currentStopOrder ?? 1,
          completedStopIdsCsv: completedStopId != null ? '$completedStopId' : '',
          isPaused: isPaused ?? false,
          startedAt: now,
          updatedAt: now,
        ),
      );
      return progress;
    }

    final ids = progress.completedStopIdsCsv
        .split(',')
        .where((s) => s.trim().isNotEmpty)
        .toSet();
    if (completedStopId != null) {
      ids.add('$completedStopId');
    }

    return UserProgress.db.updateRow(
      session,
      progress.copyWith(
        currentStopOrder: currentStopOrder ?? progress.currentStopOrder,
        completedStopIdsCsv: ids.join(','),
        isPaused: isPaused ?? progress.isPaused,
        updatedAt: now,
      ),
    );
  }
}
