import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/place_service.dart';

class PlaceEndpoint extends Endpoint {
  Future<PaginatedPlacesDto> listPlaces(
    Session session, {
    String? query,
    String? category,
    String? period,
    bool onlyHidden = false,
    double? lat,
    double? lng,
    int? limit,
    int? offset,
  }) async {
    RateLimiter.check(
      bucket: 'place_search',
      actorKey: AuthHelper.actorKey(session),
      maxRequests: 60,
      window: const Duration(minutes: 1),
    );
    if (lat != null && lng != null) {
      Validators.requireCoordinates(lat, lng);
    }
    return PlaceService.listPlaces(
      session,
      query: Validators.optionalTrimmed(query, field: 'query', maxLength: 100),
      category: Validators.optionalTrimmed(category, field: 'category', maxLength: 60),
      period: Validators.optionalTrimmed(period, field: 'period', maxLength: 60),
      onlyHidden: onlyHidden,
      lat: lat,
      lng: lng,
      limit: Validators.clampLimit(limit),
      offset: Validators.clampOffset(offset),
    );
  }

  Future<PlaceBundleDto> getPlaceBundle(
    Session session,
    String slug, {
    double? lat,
    double? lng,
  }) async {
    final safeSlug = Validators.requireNonEmpty(slug, field: 'slug', maxLength: 100);
    if (lat != null && lng != null) {
      Validators.requireCoordinates(lat, lng);
    }
    return PlaceService.getBundle(session, safeSlug, lat: lat, lng: lng);
  }

  Future<DailyTimeCapsuleDto?> getDailyTimeCapsule(Session session) {
    return PlaceService.getDailyTimeCapsule(session);
  }

  Future<List<RecommendationDto>> getRecommendations(
    Session session, {
    double? lat,
    double? lng,
    int? limit,
  }) {
    if (lat != null && lng != null) {
      Validators.requireCoordinates(lat, lng);
    }
    return PlaceService.getRecommendations(
      session,
      lat: lat,
      lng: lng,
      limit: Validators.clampLimit(limit, fallback: 5, max: 10),
    );
  }

  Future<List<HistoricalAsset>> getAuthenticityAssets(
    Session session, {
    int? placeId,
  }) {
    if (placeId != null) {
      return HistoricalAsset.db.find(
        session,
        where: (t) => t.placeId.equals(placeId),
        orderBy: (t) => t.yearSort,
      );
    }
    return HistoricalAsset.db.find(session, orderBy: (t) => t.yearSort);
  }
}
