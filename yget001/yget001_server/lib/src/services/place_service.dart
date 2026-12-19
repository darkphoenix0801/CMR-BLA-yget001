import 'package:serverpod/serverpod.dart';

import '../core/geo_utils.dart';
import '../generated/protocol.dart';
import 'condition_service.dart';

class PlaceService {
  PlaceService._();

  static Future<PlaceSummaryDto> buildSummary(
    Session session,
    Place place, {
    double? userLat,
    double? userLng,
  }) async {
    final pId = place.id!;
    final assets = await HistoricalAsset.db.find(
      session,
      where: (t) => t.placeId.equals(pId),
      orderBy: (t) => t.yearSort,
    );
    final storyCount = await Story.db.count(
      session,
      where: (t) => t.placeId.equals(pId) & t.isPublished.equals(true),
    );
    final memoryCount = await Memory.db.count(
      session,
      where: (t) =>
          t.placeId.equals(pId) &
          t.moderationStatus.equals(ModerationStatus.approved),
    );
    final hiddenCount = await HiddenDetail.db.count(
      session,
      where: (t) => t.placeId.equals(pId),
    );
    final cond = await ConditionService.getCurrentRecord(session, pId);
    final dist = (userLat != null && userLng != null)
        ? GeoUtils.haversineMeters(userLat, userLng, place.latitude, place.longitude)
        : null;

    return PlaceSummaryDto(
      place: place,
      distanceMeters: dist,
      conditionStatus: cond?.status ?? ConditionStatus.unknown,
      assetCount: assets.length,
      storyCount: storyCount,
      memoryCount: memoryCount,
      hiddenDetailCount: hiddenCount,
      earliestYearLabel: assets.isNotEmpty ? assets.first.yearLabel : null,
      latestYearLabel: assets.isNotEmpty ? assets.last.yearLabel : null,
    );
  }

  static Future<PaginatedPlacesDto> listPlaces(
    Session session, {
    String? query,
    String? category,
    String? period,
    bool onlyHidden = false,
    double? lat,
    double? lng,
    required int limit,
    required int offset,
  }) async {
    final allPlaces = await Place.db.find(
      session,
      where: (t) => t.isApproved.equals(true),
      orderBy: (t) => t.name,
    );

    final q = query?.trim().toLowerCase() ?? '';
    final cat = category?.trim().toLowerCase() ?? '';
    final per = period?.trim().toLowerCase() ?? '';

    final filtered = allPlaces.where((p) {
      if (onlyHidden && !p.isHiddenOrLesserKnown) return false;
      if (cat.isNotEmpty && cat != 'all' && !p.category.toLowerCase().contains(cat)) {
        return false;
      }
      if (per.isNotEmpty && per != 'all' && !p.era.toLowerCase().contains(per)) {
        return false;
      }
      if (q.isNotEmpty) {
        final hay =
            '${p.name} ${p.subtitle} ${p.summary} ${p.era} ${p.category} ${p.areaName} ${p.architecturalStyle ?? ''}'
                .toLowerCase();
        if (!hay.contains(q)) return false;
      }
      return true;
    }).toList();

    final summaries = <PlaceSummaryDto>[];
    for (final p in filtered) {
      summaries.add(
        await buildSummary(session, p, userLat: lat, userLng: lng),
      );
    }

    if (lat != null && lng != null) {
      summaries.sort(
        (a, b) => (a.distanceMeters ?? double.infinity)
            .compareTo(b.distanceMeters ?? double.infinity),
      );
    }

    final total = summaries.length;
    final pageItems = summaries.skip(offset).take(limit).toList();
    return PaginatedPlacesDto(
      items: pageItems,
      total: total,
      limit: limit,
      offset: offset,
    );
  }

  static Future<PlaceBundleDto> getBundle(
    Session session,
    String slug, {
    double? lat,
    double? lng,
  }) async {
    final place = await Place.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(slug) & t.isApproved.equals(true),
    );
    if (place == null) {
      throw AppApiException(
        code: ApiErrorCode.notFound,
        message: 'Heritage place "$slug" was not found.',
      );
    }
    final pId = place.id!;
    final assets = await HistoricalAsset.db.find(
      session,
      where: (t) => t.placeId.equals(pId),
      orderByList: (t) => [t.yearSort.asc(), t.sortOrder.asc()],
    );
    final stories = await Story.db.find(
      session,
      where: (t) => t.placeId.equals(pId) & t.isPublished.equals(true),
      orderBy: (t) => t.id,
    );
    final events = await TimelineEvent.db.find(
      session,
      where: (t) => t.placeId.equals(pId),
      orderByList: (t) => [t.yearSort.asc(), t.sortOrder.asc()],
    );
    final hidden = await HiddenDetail.db.find(
      session,
      where: (t) => t.placeId.equals(pId),
      orderBy: (t) => t.number,
    );
    final memories = await Memory.db.find(
      session,
      where: (t) =>
          t.placeId.equals(pId) &
          t.moderationStatus.equals(ModerationStatus.approved),
      orderBy: (t) => t.createdAt.desc(),
      limit: 30,
    );
    final condition = await ConditionService.getCurrentRecord(session, pId);
    final prevention = await ConditionService.getPreventionMeasures(session, pId);
    final advisories = ConditionService.getVisitorAdvisories(place);
    final dist = (lat != null && lng != null)
        ? GeoUtils.haversineMeters(lat, lng, place.latitude, place.longitude)
        : null;

    return PlaceBundleDto(
      place: place,
      distanceMeters: dist,
      assets: assets,
      stories: stories,
      timelineEvents: events,
      hiddenDetails: hidden,
      approvedMemories: memories,
      conditionRecord: condition,
      preventionMeasures: prevention,
      visitorAdvisories: advisories,
    );
  }

  static Future<DailyTimeCapsuleDto?> getDailyTimeCapsule(
    Session session,
  ) async {
    final archivalAssets = await HistoricalAsset.db.find(
      session,
      where: (t) =>
          t.assetBadge.equals(AssetBadge.authenticArchivalPhotograph),
      orderBy: (t) => t.yearSort,
    );
    final pool = archivalAssets.isNotEmpty
        ? archivalAssets
        : await HistoricalAsset.db.find(session, orderBy: (t) => t.yearSort);
    if (pool.isEmpty) return null;

    final dayOfYear =
        DateTime.now().toUtc().difference(DateTime.utc(DateTime.now().year)).inDays;
    final chosen = pool[dayOfYear % pool.length];
    final place = await Place.db.findById(session, chosen.placeId);
    if (place == null) return null;

    return DailyTimeCapsuleDto(
      dateLabel: 'Daily Time Capsule • ${chosen.yearLabel}',
      place: place,
      asset: chosen,
      teaser: chosen.changeNote,
      sourceAttribution: chosen.attributionText,
    );
  }

  static Future<List<RecommendationDto>> getRecommendations(
    Session session, {
    double? lat,
    double? lng,
    int limit = 5,
  }) async {
    final list = await listPlaces(
      session,
      lat: lat,
      lng: lng,
      limit: 50,
      offset: 0,
    );
    final recs = <RecommendationDto>[];
    for (final s in list.items) {
      String reason;
      if (s.conditionStatus == ConditionStatus.atRisk) {
        reason =
            'Active conservation story — documented at-risk heritage site needing awareness.';
      } else if (s.place.isHiddenOrLesserKnown) {
        reason =
            'Lesser-known gem tucked off standard tourist routes.';
      } else if (s.distanceMeters != null && s.distanceMeters! < 4000) {
        final km = (s.distanceMeters! / 1000).toStringAsFixed(1);
        reason = 'Close to you (~$km km away) with ${s.assetCount} dated photos.';
      } else if (s.assetCount >= 3) {
        reason =
            'Complete chronological photo timeline (${s.earliestYearLabel} to ${s.latestYearLabel}).';
      } else {
        reason = 'Verified heritage landmark featured in Hyderabad discovery trails.';
      }
      recs.add(RecommendationDto(placeSummary: s, reason: reason));
    }
    return recs.take(limit).toList();
  }
}
