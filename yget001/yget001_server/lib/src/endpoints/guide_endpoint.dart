import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/guide_service.dart';

/// Footsteps AI — Grounded Heritage Guide endpoint group.
class GuideEndpoint extends Endpoint {
  Future<List<GuideSuggestedQuestionDto>> getSuggestedQuestions(
    Session session,
    int placeId,
  ) {
    return GuideService.getSuggestedQuestions(session, placeId);
  }

  Future<GuideAnswerDto> askGuide(
    Session session, {
    required int placeId,
    required String question,
    String language = 'en',
  }) async {
    RateLimiter.check(
      bucket: 'guide_ask',
      actorKey: AuthHelper.actorKey(session),
      maxRequests: 20,
      window: const Duration(minutes: 1),
    );
    final cleanQ = Validators.sanitizeUserText(
      Validators.requireNonEmpty(
        question,
        field: 'question',
        minLength: 3,
        maxLength: 300,
      ),
    );
    return GuideService.ask(
      session,
      placeId: placeId,
      question: cleanQ,
      language: language,
    );
  }

  Future<GuideAnswerDto> explainStory(
    Session session, {
    required int storyId,
    String language = 'en',
  }) async {
    RateLimiter.check(
      bucket: 'guide_ask',
      actorKey: AuthHelper.actorKey(session),
      maxRequests: 20,
      window: const Duration(minutes: 1),
    );
    return GuideService.explainStory(
      session,
      storyId: storyId,
      language: language,
    );
  }

  Future<WalkPlanDto> planWalk(
    Session session, {
    required int minutesAvailable,
    required List<String> interests,
    double? lat,
    double? lng,
    bool saveAsDraft = false,
  }) async {
    RateLimiter.check(
      bucket: 'guide_walk',
      actorKey: AuthHelper.actorKey(session),
      maxRequests: 10,
      window: const Duration(minutes: 1),
    );
    if (lat != null && lng != null) {
      Validators.requireCoordinates(lat, lng);
    }
    final userId = saveAsDraft ? AuthHelper.requireUserId(session) : null;
    return GuideService.planWalk(
      session,
      minutesAvailable: minutesAvailable,
      interests: interests,
      userLat: lat,
      userLng: lng,
      saveForUserId: userId,
    );
  }

  Future<bool> submitFeedback(
    Session session, {
    required int placeId,
    required String question,
    required String answerSnippet,
    required List<String> citedIds,
    required bool isHelpful,
    required String modelVersion,
  }) async {
    await GuideFeedback.db.insertRow(
      session,
      GuideFeedback(
        userId: AuthHelper.currentUserId(session),
        placeId: placeId,
        question: Validators.requireNonEmpty(question, field: 'question', maxLength: 300),
        answerSnippet: Validators.requireNonEmpty(
          answerSnippet,
          field: 'answerSnippet',
          maxLength: 500,
        ),
        citedIdsCsv: citedIds.join(','),
        isHelpful: isHelpful,
        modelVersion: modelVersion,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return true;
  }
}
