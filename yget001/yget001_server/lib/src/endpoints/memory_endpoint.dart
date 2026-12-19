import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/community_service.dart';

class MemoryEndpoint extends Endpoint {
  Future<PaginatedMemoriesDto> listMemories(
    Session session, {
    int? placeId,
    int? limit,
    int? offset,
  }) {
    return CommunityService.listApprovedMemories(
      session,
      placeId: placeId,
      limit: Validators.clampLimit(limit),
      offset: Validators.clampOffset(offset),
    );
  }

  Future<Memory> submitMemory(
    Session session, {
    required int placeId,
    required String title,
    required String description,
    String? approximateYear,
    String? photoUrl,
    required AttributionPreference attributionPreference,
    String? displayName,
  }) async {
    final userId = AuthHelper.requireUserId(session);
    RateLimiter.check(
      bucket: 'memory_write',
      actorKey: userId,
      maxRequests: 10,
      window: const Duration(minutes: 5),
    );
    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw AppApiException(
        code: ApiErrorCode.notFound,
        message: 'Place not found.',
      );
    }
    final cleanTitle = Validators.sanitizeUserText(
      Validators.requireNonEmpty(title, field: 'title', minLength: 3, maxLength: 120),
    );
    final cleanDesc = Validators.sanitizeUserText(
      Validators.requireNonEmpty(
        description,
        field: 'description',
        minLength: 10,
        maxLength: 2000,
      ),
    );
    final safeAuthor = attributionPreference == AttributionPreference.anonymous
        ? 'Anonymous Contributor'
        : (Validators.optionalTrimmed(displayName, field: 'displayName', maxLength: 60) ??
            'Community Contributor');

    return Memory.db.insertRow(
      session,
      Memory(
        placeId: placeId,
        authorUserId: userId,
        title: cleanTitle,
        description: cleanDesc,
        approximateYear: Validators.optionalTrimmed(
          approximateYear,
          field: 'approximateYear',
          maxLength: 30,
        ),
        photoUrl: Validators.optionalSafeUrl(photoUrl, field: 'photoUrl'),
        attributionPreference: attributionPreference,
        displayAuthor: safeAuthor,
        isSampleData: false,
        moderationStatus: ModerationStatus.pending,
        verificationLabel: VerificationLabel.personalRecollection,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<bool> deleteOwnMemory(Session session, int memoryId) async {
    final userId = AuthHelper.requireUserId(session);
    final memory = await Memory.db.findById(session, memoryId);
    if (memory == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Memory not found.');
    }
    if (memory.authorUserId != userId) {
      throw AppApiException(
        code: ApiErrorCode.forbidden,
        message: 'You can only delete your own memories.',
      );
    }
    await Memory.db.deleteRow(session, memory);
    return true;
  }

  Future<bool> reportMemory(
    Session session, {
    required int memoryId,
    required String reason,
    String? details,
  }) async {
    final userId = AuthHelper.requireUserId(session);
    final memory = await Memory.db.findById(session, memoryId);
    if (memory == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Memory not found.');
    }
    await ContentReport.db.insertRow(
      session,
      ContentReport(
        reporterUserId: userId,
        targetType: TargetEntityType.memory,
        targetId: memoryId,
        reason: Validators.requireNonEmpty(reason, field: 'reason', maxLength: 100),
        details: Validators.optionalTrimmed(details, field: 'details', maxLength: 500),
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await Memory.db.updateRow(
      session,
      memory.copyWith(reportCount: memory.reportCount + 1),
    );
    return true;
  }
}
