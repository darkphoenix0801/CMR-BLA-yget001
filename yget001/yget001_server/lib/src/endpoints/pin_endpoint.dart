import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/community_service.dart';

class PinEndpoint extends Endpoint {
  Future<PaginatedPinsDto> getPlacePins(
    Session session, {
    int? limit,
    int? offset,
  }) {
    return CommunityService.listApprovedPins(
      session,
      limit: Validators.clampLimit(limit),
      offset: Validators.clampOffset(offset),
    );
  }

  Future<PlacePin> submitPlacePin(
    Session session, {
    required String name,
    required String category,
    required String description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    required double latitude,
    required double longitude,
  }) async {
    final userId = AuthHelper.requireUserId(session);
    RateLimiter.check(
      bucket: 'pin_write',
      actorKey: userId,
      maxRequests: 10,
      window: const Duration(minutes: 5),
    );
    Validators.requireCoordinates(latitude, longitude);
    return PlacePin.db.insertRow(
      session,
      PlacePin(
        creatorUserId: userId,
        name: Validators.sanitizeUserText(
          Validators.requireNonEmpty(name, field: 'name', minLength: 3, maxLength: 100),
        ),
        category: Validators.sanitizeUserText(
          Validators.requireNonEmpty(category, field: 'category', maxLength: 60),
        ),
        description: Validators.sanitizeUserText(
          Validators.requireNonEmpty(
            description,
            field: 'description',
            minLength: 10,
            maxLength: 1500,
          ),
        ),
        approximateEra: Validators.optionalTrimmed(
          approximateEra,
          field: 'approximateEra',
          maxLength: 60,
        ),
        accessNotes: Validators.optionalTrimmed(
          accessNotes,
          field: 'accessNotes',
          maxLength: 400,
        ),
        photoUrl: Validators.optionalSafeUrl(photoUrl, field: 'photoUrl'),
        latitude: latitude,
        longitude: longitude,
        sourceType: PlacePinSourceType.community,
        moderationStatus: ModerationStatus.pending,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<bool> deleteOwnPin(Session session, int pinId) async {
    final userId = AuthHelper.requireUserId(session);
    final pin = await PlacePin.db.findById(session, pinId);
    if (pin == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Pin not found.');
    }
    if (pin.creatorUserId != userId) {
      throw AppApiException(
        code: ApiErrorCode.forbidden,
        message: 'You can only delete your own place pins.',
      );
    }
    await PlacePin.db.deleteRow(session, pin);
    return true;
  }

  Future<bool> reportPlacePin(
    Session session, {
    required int pinId,
    required String reason,
    String? details,
  }) async {
    final userId = AuthHelper.requireUserId(session);
    final pin = await PlacePin.db.findById(session, pinId);
    if (pin == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Pin not found.');
    }
    await ContentReport.db.insertRow(
      session,
      ContentReport(
        reporterUserId: userId,
        targetType: TargetEntityType.placePin,
        targetId: pinId,
        reason: Validators.requireNonEmpty(reason, field: 'reason', maxLength: 100),
        details: Validators.optionalTrimmed(details, field: 'details', maxLength: 500),
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await PlacePin.db.updateRow(session, pin.copyWith(reportCount: pin.reportCount + 1));
    return true;
  }
}
