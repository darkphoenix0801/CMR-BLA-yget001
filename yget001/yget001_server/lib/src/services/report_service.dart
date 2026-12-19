import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ReportService {
  ReportService._();

  static Future<DamageReport> submitDamageReport(
    Session session, {
    required String reporterUserId,
    required int placeId,
    required DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    required bool exifStrippedConfirmed,
  }) async {
    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw AppApiException(
        code: ApiErrorCode.notFound,
        message: 'Selected heritage place not found.',
      );
    }
    final now = DateTime.now().toUtc();
    return DamageReport.db.insertRow(
      session,
      DamageReport(
        placeId: placeId,
        reporterUserId: reporterUserId,
        category: category,
        description: description,
        photoUrl: photoUrl,
        latitude: latitude ?? place.latitude,
        longitude: longitude ?? place.longitude,
        status: DamageReportStatus.submitted,
        exifStrippedConfirmed: exifStrippedConfirmed,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  static Future<List<DamageReport>> getMyReports(
    Session session,
    String userId,
  ) {
    return DamageReport.db.find(
      session,
      where: (t) => t.reporterUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }
}
