import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/report_service.dart';

class ReportEndpoint extends Endpoint {
  Future<DamageReport> submitDamageReport(
    Session session, {
    required int placeId,
    required DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    bool exifStrippedConfirmed = true,
  }) async {
    final userId = AuthHelper.requireUserId(session);
    RateLimiter.check(
      bucket: 'damage_report_write',
      actorKey: userId,
      maxRequests: 10,
      window: const Duration(minutes: 5),
    );
    if (latitude != null && longitude != null) {
      Validators.requireCoordinates(latitude, longitude);
    }
    final cleanDesc = Validators.sanitizeUserText(
      Validators.requireNonEmpty(
        description,
        field: 'description',
        minLength: 10,
        maxLength: 2000,
      ),
    );
    return ReportService.submitDamageReport(
      session,
      reporterUserId: userId,
      placeId: placeId,
      category: category,
      description: cleanDesc,
      photoUrl: Validators.optionalSafeUrl(photoUrl, field: 'photoUrl'),
      latitude: latitude,
      longitude: longitude,
      exifStrippedConfirmed: exifStrippedConfirmed,
    );
  }

  Future<List<DamageReport>> getMyReports(Session session) async {
    final userId = AuthHelper.requireUserId(session);
    return ReportService.getMyReports(session, userId);
  }

  Future<DamageReport> getReportStatus(Session session, int reportId) async {
    final userId = AuthHelper.requireUserId(session);
    final role = await AuthHelper.getUserRole(session, userId);
    final report = await DamageReport.db.findById(session, reportId);
    if (report == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Report not found.');
    }
    if (report.reporterUserId != userId &&
        role != AppRole.authority &&
        role != AppRole.moderator) {
      throw AppApiException(
        code: ApiErrorCode.forbidden,
        message: 'You can only view status for your own reports.',
      );
    }
    return report;
  }
}
