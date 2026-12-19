import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/rate_limiter.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';
import '../services/authority_service.dart';

/// Role-gated Government Heritage Panel endpoint.
/// Strictly rejects unauthenticated or citizen-role callers on every method.
class AuthorityEndpoint extends Endpoint {
  Future<AuthorityDashboardDto> getAuthorityDashboard(
    Session session, {
    int? selectedPlaceId,
  }) async {
    await AuthHelper.requireAnyRole(
      session,
      {AppRole.authority, AppRole.moderator},
    );
    return AuthorityService.getDashboard(
      session,
      selectedPlaceId: selectedPlaceId,
    );
  }

  Future<PaginatedDamageReportsDto> listReports(
    Session session, {
    DamageReportStatus? status,
    int? placeId,
    int? limit,
    int? offset,
  }) async {
    await AuthHelper.requireAnyRole(
      session,
      {AppRole.authority, AppRole.moderator},
    );
    final safeLimit = Validators.clampLimit(limit);
    final safeOffset = Validators.clampOffset(offset);
    final total = await DamageReport.db.count(
      session,
      where: (t) {
        Expression expr = Constant.bool(true);
        if (status != null) expr = expr & t.status.equals(status);
        if (placeId != null) expr = expr & t.placeId.equals(placeId);
        return expr;
      },
    );
    final items = await DamageReport.db.find(
      session,
      where: (t) {
        Expression expr = Constant.bool(true);
        if (status != null) expr = expr & t.status.equals(status);
        if (placeId != null) expr = expr & t.placeId.equals(placeId);
        return expr;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
      offset: safeOffset,
    );
    return PaginatedDamageReportsDto(
      items: items,
      total: total,
      limit: safeLimit,
      offset: safeOffset,
    );
  }

  Future<DamageReport> updateReportStatus(
    Session session, {
    required int reportId,
    required DamageReportStatus newStatus,
    String? officialNote,
  }) async {
    final actor = await AuthHelper.requireAnyRole(session, {AppRole.authority});
    RateLimiter.check(
      bucket: 'authority_write',
      actorKey: actor.userId,
      maxRequests: 30,
      window: const Duration(minutes: 1),
    );
    final report = await DamageReport.db.findById(session, reportId);
    if (report == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Report not found.');
    }
    final updated = await DamageReport.db.updateRow(
      session,
      report.copyWith(
        status: newStatus,
        officialNote: Validators.optionalTrimmed(
          officialNote,
          field: 'officialNote',
          maxLength: 1000,
        ),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    await AuthorityService.writeAudit(
      session,
      actorUserId: actor.userId,
      actorRole: actor.role,
      action: 'updateReportStatus',
      targetType: 'damage_report',
      targetId: reportId,
      beforeJson: '{"status":"${report.status.name}"}',
      afterJson: '{"status":"${updated.status.name}"}',
      note: updated.officialNote,
    );
    return updated;
  }

  Future<ConditionRecord> upsertConditionRecord(
    Session session, {
    required int placeId,
    required ConditionStatus status,
    required String summary,
    required String sourceName,
    required String sourceUrl,
    required String assessedDate,
    required String assessedBy,
  }) async {
    final actor = await AuthHelper.requireAnyRole(session, {AppRole.authority});
    RateLimiter.check(
      bucket: 'authority_write',
      actorKey: actor.userId,
      maxRequests: 20,
      window: const Duration(minutes: 1),
    );
    final safeUrl = Validators.optionalSafeUrl(sourceUrl, field: 'sourceUrl');
    if (safeUrl == null) {
      throw AppApiException(
        code: ApiErrorCode.validationError,
        field: 'sourceUrl',
        message: 'A cited source URL is mandatory for condition updates.',
      );
    }

    // Mark previous current records as historical
    final existing = await ConditionRecord.db.find(
      session,
      where: (t) => t.placeId.equals(placeId) & t.isCurrent.equals(true),
    );
    for (final old in existing) {
      await ConditionRecord.db.updateRow(session, old.copyWith(isCurrent: false));
    }

    final created = await ConditionRecord.db.insertRow(
      session,
      ConditionRecord(
        placeId: placeId,
        status: status,
        summary: Validators.requireNonEmpty(summary, field: 'summary', maxLength: 1500),
        sourceName: Validators.requireNonEmpty(sourceName, field: 'sourceName', maxLength: 200),
        sourceUrl: safeUrl,
        assessedDate: Validators.requireNonEmpty(
          assessedDate,
          field: 'assessedDate',
          maxLength: 80,
        ),
        assessedBy: Validators.requireNonEmpty(assessedBy, field: 'assessedBy', maxLength: 150),
        isCurrent: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await AuthorityService.writeAudit(
      session,
      actorUserId: actor.userId,
      actorRole: actor.role,
      action: 'upsertConditionRecord',
      targetType: 'condition_record',
      targetId: created.id!,
      beforeJson: existing.isNotEmpty
          ? AuthorityService.encodeCondition(existing.first)
          : null,
      afterJson: AuthorityService.encodeCondition(created),
    );
    return created;
  }

  Future<PreventionMeasure> upsertPreventionMeasure(
    Session session, {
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
  }) async {
    final actor = await AuthHelper.requireAnyRole(session, {AppRole.authority});
    final safeUrl = Validators.optionalSafeUrl(sourceUrl, field: 'sourceUrl');
    if (safeUrl == null) {
      throw AppApiException(
        code: ApiErrorCode.validationError,
        field: 'sourceUrl',
        message: 'A cited source URL is required for prevention measures.',
      );
    }

    final now = DateTime.now().toUtc();
    PreventionMeasure saved;
    if (measureId != null) {
      final existing = await PreventionMeasure.db.findById(session, measureId);
      if (existing == null) {
        throw AppApiException(
          code: ApiErrorCode.notFound,
          message: 'Prevention measure not found.',
        );
      }
      saved = await PreventionMeasure.db.updateRow(
        session,
        existing.copyWith(
          category: category,
          title: Validators.requireNonEmpty(title, field: 'title', maxLength: 160),
          description: Validators.requireNonEmpty(
            description,
            field: 'description',
            maxLength: 1000,
          ),
          priority: priority,
          status: status,
          responsibleDepartment: Validators.requireNonEmpty(
            responsibleDepartment,
            field: 'responsibleDepartment',
            maxLength: 120,
          ),
          sourceName: Validators.requireNonEmpty(sourceName, field: 'sourceName', maxLength: 200),
          sourceUrl: safeUrl,
          reviewState: reviewState,
          updatedAt: now,
        ),
      );
    } else {
      saved = await PreventionMeasure.db.insertRow(
        session,
        PreventionMeasure(
          placeId: placeId,
          category: category,
          title: Validators.requireNonEmpty(title, field: 'title', maxLength: 160),
          description: Validators.requireNonEmpty(
            description,
            field: 'description',
            maxLength: 1000,
          ),
          priority: priority,
          status: status,
          responsibleDepartment: Validators.requireNonEmpty(
            responsibleDepartment,
            field: 'responsibleDepartment',
            maxLength: 120,
          ),
          sourceName: Validators.requireNonEmpty(sourceName, field: 'sourceName', maxLength: 200),
          sourceUrl: safeUrl,
          reviewState: reviewState,
          updatedAt: now,
        ),
      );
    }

    await AuthorityService.writeAudit(
      session,
      actorUserId: actor.userId,
      actorRole: actor.role,
      action: measureId == null
          ? 'createPreventionMeasure'
          : 'updatePreventionMeasure',
      targetType: 'prevention_measure',
      targetId: saved.id!,
      afterJson: '{"status":"${saved.status.name}","priority":"${saved.priority.name}"}',
    );
    return saved;
  }

  Future<PlaceExportDto> exportPlaceSummary(
    Session session,
    int placeId,
  ) async {
    await AuthHelper.requireAnyRole(session, {AppRole.authority});
    return AuthorityService.buildExportSummary(session, placeId);
  }

  Future<PaginatedAuditLogsDto> getAuditLog(
    Session session, {
    int? limit,
    int? offset,
  }) async {
    await AuthHelper.requireAnyRole(
      session,
      {AppRole.authority, AppRole.moderator},
    );
    final safeLimit = Validators.clampLimit(limit);
    final safeOffset = Validators.clampOffset(offset);
    final total = await AuditLog.db.count(session);
    final items = await AuditLog.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
      offset: safeOffset,
    );
    return PaginatedAuditLogsDto(
      items: items,
      total: total,
      limit: safeLimit,
      offset: safeOffset,
    );
  }

  Future<ModerationQueueDto> listModerationQueue(Session session) async {
    await AuthHelper.requireAnyRole(
      session,
      {AppRole.authority, AppRole.moderator},
    );
    final memories = await Memory.db.find(
      session,
      where: (t) => t.moderationStatus.equals(ModerationStatus.pending),
      orderBy: (t) => t.createdAt.asc(),
      limit: 50,
    );
    final pins = await PlacePin.db.find(
      session,
      where: (t) => t.moderationStatus.equals(ModerationStatus.pending),
      orderBy: (t) => t.createdAt.asc(),
      limit: 50,
    );
    return ModerationQueueDto(pendingMemories: memories, pendingPins: pins);
  }

  Future<Memory> moderateMemory(
    Session session, {
    required int memoryId,
    required ModerationStatus newStatus,
  }) async {
    final actor = await AuthHelper.requireAnyRole(
      session,
      {AppRole.authority, AppRole.moderator},
    );
    final mem = await Memory.db.findById(session, memoryId);
    if (mem == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Memory not found.');
    }
    final updated = await Memory.db.updateRow(
      session,
      mem.copyWith(moderationStatus: newStatus),
    );
    await AuthorityService.writeAudit(
      session,
      actorUserId: actor.userId,
      actorRole: actor.role,
      action: 'moderateMemory',
      targetType: 'memory',
      targetId: memoryId,
      beforeJson: '{"status":"${mem.moderationStatus.name}"}',
      afterJson: '{"status":"${newStatus.name}"}',
    );
    return updated;
  }

  Future<PlacePin> moderatePin(
    Session session, {
    required int pinId,
    required ModerationStatus newStatus,
  }) async {
    final actor = await AuthHelper.requireAnyRole(
      session,
      {AppRole.authority, AppRole.moderator},
    );
    final pin = await PlacePin.db.findById(session, pinId);
    if (pin == null) {
      throw AppApiException(code: ApiErrorCode.notFound, message: 'Pin not found.');
    }
    final updated = await PlacePin.db.updateRow(
      session,
      pin.copyWith(moderationStatus: newStatus),
    );
    await AuthorityService.writeAudit(
      session,
      actorUserId: actor.userId,
      actorRole: actor.role,
      action: 'moderatePin',
      targetType: 'place_pin',
      targetId: pinId,
      beforeJson: '{"status":"${pin.moderationStatus.name}"}',
      afterJson: '{"status":"${newStatus.name}"}',
    );
    return updated;
  }
}
