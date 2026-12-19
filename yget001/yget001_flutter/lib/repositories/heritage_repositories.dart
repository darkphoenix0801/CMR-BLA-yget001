import 'package:yget001_client/yget001_client.dart';

import '../client.dart';

/// Repository layer isolating UI & providers from the generated Serverpod `Client`.
class HeritageRepository {
  const HeritageRepository(this._client);

  final Client _client;

  Future<AppHealthStatus> ping() => _client.health.ping();

  Future<PaginatedPlacesDto> listPlaces({
    String? query,
    String? category,
    String? period,
    bool onlyHidden = false,
    double? lat,
    double? lng,
    int limit = 20,
    int offset = 0,
  }) =>
      _client.place.listPlaces(
        query: query,
        category: category,
        period: period,
        onlyHidden: onlyHidden,
        lat: lat,
        lng: lng,
        limit: limit,
        offset: offset,
      );

  Future<PlaceBundleDto> getPlaceBundle(
    String slug, {
    double? lat,
    double? lng,
  }) =>
      _client.place.getPlaceBundle(slug, lat: lat, lng: lng);

  Future<DailyTimeCapsuleDto?> getDailyTimeCapsule() =>
      _client.place.getDailyTimeCapsule();

  Future<List<RecommendationDto>> getRecommendations({
    double? lat,
    double? lng,
    int limit = 5,
  }) =>
      _client.place.getRecommendations(lat: lat, lng: lng, limit: limit);

  Future<List<HistoricalAsset>> getAuthenticityAssets({int? placeId}) =>
      _client.place.getAuthenticityAssets(placeId: placeId);
}

class MapAndEmergencyRepository {
  const MapAndEmergencyRepository(this._client);

  final Client _client;

  Future<List<MapMarkerDto>> getMapMarkers({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    required List<String> layers,
    double zoom = 12,
  }) =>
      _client.map.getMapMarkers(
        minLat: minLat,
        maxLat: maxLat,
        minLng: minLng,
        maxLng: maxLng,
        layers: layers,
        zoom: zoom,
      );

  Future<RouteResultDto> getRoute({
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required String mode,
  }) =>
      _client.map.getRoute(
        originLat: originLat,
        originLng: originLng,
        destLat: destLat,
        destLng: destLng,
        mode: mode,
      );

  Future<EmergencyResponseDto> getNearbyEmergencyServices({
    required double lat,
    required double lng,
    int radiusMeters = 3500,
    List<String>? types,
  }) =>
      _client.emergency.getNearbyEmergencyServices(
        lat: lat,
        lng: lng,
        radiusMeters: radiusMeters,
        types: types,
      );

  Future<List<EmergencyNumberDto>> getEmergencyNumbers() =>
      _client.emergency.getEmergencyNumbers();
}

class ContentAndCommunityRepository {
  const ContentAndCommunityRepository(this._client);

  final Client _client;

  Future<PaginatedStoriesDto> listStories({
    StoryCategory? category,
    int? placeId,
    String? query,
  }) =>
      _client.story.listStories(
        category: category,
        placeId: placeId,
        query: query,
      );

  Future<Story> getStory(int storyId) => _client.story.getStory(storyId);

  Future<PaginatedMemoriesDto> listMemories({int? placeId}) =>
      _client.memory.listMemories(placeId: placeId);

  Future<Memory> submitMemory({
    required int placeId,
    required String title,
    required String description,
    String? approximateYear,
    String? photoUrl,
    required AttributionPreference attributionPreference,
    String? displayName,
  }) =>
      _client.memory.submitMemory(
        placeId: placeId,
        title: title,
        description: description,
        approximateYear: approximateYear,
        photoUrl: photoUrl,
        attributionPreference: attributionPreference,
        displayName: displayName,
      );

  Future<bool> deleteOwnMemory(int id) => _client.memory.deleteOwnMemory(id);

  Future<bool> reportMemory(int id, String reason, {String? details}) =>
      _client.memory.reportMemory(memoryId: id, reason: reason, details: details);

  Future<PaginatedPinsDto> listPins() => _client.pin.getPlacePins();

  Future<PlacePin> submitPlacePin({
    required String name,
    required String category,
    required String description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    required double latitude,
    required double longitude,
  }) =>
      _client.pin.submitPlacePin(
        name: name,
        category: category,
        description: description,
        approximateEra: approximateEra,
        accessNotes: accessNotes,
        photoUrl: photoUrl,
        latitude: latitude,
        longitude: longitude,
      );
}

class JourneyAndCollectionRepository {
  const JourneyAndCollectionRepository(this._client);

  final Client _client;

  Future<List<Journey>> listJourneys({bool includeDrafts = true}) =>
      _client.journey.listJourneys(includeDrafts: includeDrafts);

  Future<JourneyDetailDto> getJourneyDetail(
    int id, {
    double? lat,
    double? lng,
  }) =>
      _client.journey.getJourneyDetail(id, lat: lat, lng: lng);

  Future<UserProgress> updateProgress({
    required int journeyId,
    int? completedStopId,
    int? currentStopOrder,
    bool? isPaused,
  }) =>
      _client.journey.updateJourneyProgress(
        journeyId: journeyId,
        completedStopId: completedStopId,
        currentStopOrder: currentStopOrder,
        isPaused: isPaused,
      );

  Future<List<UserCollection>> getMyCollections() =>
      _client.collection.getMyCollections();

  Future<UserCollection> createCollection(String name, String description) =>
      _client.collection.createCollection(name: name, description: description);

  Future<List<SavedDiscovery>> getMySaved() => _client.collection.getMySaved();

  Future<SavedDiscovery> saveDiscovery({
    required TargetEntityType targetType,
    required int targetId,
    int? collectionId,
    String? note,
  }) =>
      _client.collection.saveDiscovery(
        targetType: targetType,
        targetId: targetId,
        collectionId: collectionId,
        note: note,
      );

  Future<bool> removeSaved(int id) =>
      _client.collection.removeSavedDiscovery(id);

  Future<ProfileSummaryDto> getMyProfileSummary() =>
      _client.collection.getMyProfileSummary();

  Future<bool> deleteMyAccountData() =>
      _client.collection.deleteMyAccountData();
}

class CivicAndGuideRepository {
  const CivicAndGuideRepository(this._client);

  final Client _client;

  Future<ConditionRecord> getConditionRecord(int placeId) =>
      _client.condition.getConditionRecord(placeId);

  Future<List<ConditionRecord>> listConditionHistory(int placeId) =>
      _client.condition.listConditionHistory(placeId);

  Future<List<PreventionMeasure>> getPreventionMeasures(int placeId) =>
      _client.condition.getPreventionMeasures(placeId);

  Future<List<VisitorAdvisoryDto>> getVisitorAdvisories(int placeId) =>
      _client.condition.getVisitorAdvisories(placeId);

  Future<DamageReport> submitDamageReport({
    required int placeId,
    required DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    bool exifStrippedConfirmed = true,
  }) =>
      _client.report.submitDamageReport(
        placeId: placeId,
        category: category,
        description: description,
        photoUrl: photoUrl,
        latitude: latitude,
        longitude: longitude,
        exifStrippedConfirmed: exifStrippedConfirmed,
      );

  Future<List<DamageReport>> getMyReports() => _client.report.getMyReports();

  Future<AuthorityDashboardDto> getAuthorityDashboard({int? selectedPlaceId}) =>
      _client.authority.getAuthorityDashboard(selectedPlaceId: selectedPlaceId);

  Future<DamageReport> updateReportStatus({
    required int reportId,
    required DamageReportStatus newStatus,
    String? officialNote,
  }) =>
      _client.authority.updateReportStatus(
        reportId: reportId,
        newStatus: newStatus,
        officialNote: officialNote,
      );

  Future<ConditionRecord> upsertConditionRecord({
    required int placeId,
    required ConditionStatus status,
    required String summary,
    required String sourceName,
    required String sourceUrl,
    required String assessedDate,
    required String assessedBy,
  }) =>
      _client.authority.upsertConditionRecord(
        placeId: placeId,
        status: status,
        summary: summary,
        sourceName: sourceName,
        sourceUrl: sourceUrl,
        assessedDate: assessedDate,
        assessedBy: assessedBy,
      );

  Future<PreventionMeasure> upsertPreventionMeasure({
    int? measureId,
    required int placeId,
    required PreventionCategory category,
    required String title,
    required String description,
    required PreventionPriority priority,
    required PreventionStatus status,
    required String responsibleDepartment,
    required String sourceName,
    required String sourceUrl,
    required ReviewState reviewState,
  }) =>
      _client.authority.upsertPreventionMeasure(
        measureId: measureId,
        placeId: placeId,
        category: category,
        title: title,
        description: description,
        priority: priority,
        status: status,
        responsibleDepartment: responsibleDepartment,
        sourceName: sourceName,
        sourceUrl: sourceUrl,
        reviewState: reviewState,
      );

  Future<PlaceExportDto> exportPlaceSummary(int placeId) =>
      _client.authority.exportPlaceSummary(placeId);

  Future<ModerationQueueDto> listModerationQueue() =>
      _client.authority.listModerationQueue();

  Future<Memory> moderateMemory(int id, ModerationStatus status) =>
      _client.authority.moderateMemory(memoryId: id, newStatus: status);

  Future<PlacePin> moderatePin(int id, ModerationStatus status) =>
      _client.authority.moderatePin(pinId: id, newStatus: status);

  Future<List<GuideSuggestedQuestionDto>> getSuggestedQuestions(int placeId) =>
      _client.guide.getSuggestedQuestions(placeId);

  Future<GuideAnswerDto> askGuide({
    required int placeId,
    required String question,
    String language = 'en',
  }) =>
      _client.guide.askGuide(
        placeId: placeId,
        question: question,
        language: language,
      );

  Future<GuideAnswerDto> explainStory({
    required int storyId,
    String language = 'en',
  }) =>
      _client.guide.explainStory(storyId: storyId, language: language);

  Future<WalkPlanDto> planWalk({
    required int minutesAvailable,
    required List<String> interests,
    double? lat,
    double? lng,
    bool saveAsDraft = false,
  }) =>
      _client.guide.planWalk(
        minutesAvailable: minutesAvailable,
        interests: interests,
        lat: lat,
        lng: lng,
        saveAsDraft: saveAsDraft,
      );

  Future<bool> submitGuideFeedback({
    required int placeId,
    required String question,
    required String answerSnippet,
    required List<String> citedIds,
    required bool isHelpful,
    required String modelVersion,
  }) =>
      _client.guide.submitFeedback(
        placeId: placeId,
        question: question,
        answerSnippet: answerSnippet,
        citedIds: citedIds,
        isHelpful: isHelpful,
        modelVersion: modelVersion,
      );
}

Client get serverpodClient => client;
