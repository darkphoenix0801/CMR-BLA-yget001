import 'package:serverpod/serverpod.dart';

import '../core/geo_utils.dart';
import '../generated/protocol.dart';
import 'place_service.dart';

class JourneyService {
  JourneyService._();

  static Future<List<Journey>> listJourneys(
    Session session, {
    String? userId,
    bool includeDrafts = false,
  }) {
    if (includeDrafts && userId != null) {
      return Journey.db.find(
        session,
        where: (t) => t.isDraft.equals(false) | t.ownerUserId.equals(userId),
        orderBy: (t) => t.createdAt.desc(),
      );
    }
    return Journey.db.find(
      session,
      where: (t) => t.isDraft.equals(false),
      orderBy: (t) => t.id,
    );
  }

  static Future<JourneyDetailDto> getDetail(
    Session session,
    int journeyId, {
    String? userId,
    double? userLat,
    double? userLng,
  }) async {
    final journey = await Journey.db.findById(session, journeyId);
    if (journey == null) {
      throw AppApiException(
        code: ApiErrorCode.notFound,
        message: 'Journey not found.',
      );
    }
    final stops = await JourneyStop.db.find(
      session,
      where: (t) => t.journeyId.equals(journeyId),
      orderBy: (t) => t.stopOrder,
    );

    UserProgress? progress;
    final completedIds = <int>{};
    if (userId != null) {
      progress = await UserProgress.db.findFirstRow(
        session,
        where: (t) =>
            t.ownerUserId.equals(userId) & t.journeyId.equals(journeyId),
      );
      if (progress != null && progress.completedStopIdsCsv.isNotEmpty) {
        for (final raw in progress.completedStopIdsCsv.split(',')) {
          final parsed = int.tryParse(raw.trim());
          if (parsed != null) completedIds.add(parsed);
        }
      }
    }

    final stopDtos = <JourneyStopDetailDto>[];
    Place? prevPlace;
    for (final stop in stops) {
      final place = await Place.db.findById(session, stop.placeId);
      if (place == null) continue;
      final summary = await PlaceService.buildSummary(
        session,
        place,
        userLat: userLat,
        userLng: userLng,
      );
      final legDist = prevPlace != null
          ? GeoUtils.haversineMeters(
              prevPlace.latitude,
              prevPlace.longitude,
              place.latitude,
              place.longitude,
            )
          : null;
      stopDtos.add(
        JourneyStopDetailDto(
          stop: stop,
          placeSummary: summary,
          isCompleted: completedIds.contains(stop.id),
          distanceFromPreviousMeters: legDist,
        ),
      );
      prevPlace = place;
    }

    return JourneyDetailDto(
      journey: journey,
      stops: stopDtos,
      progress: progress,
    );
  }
}
