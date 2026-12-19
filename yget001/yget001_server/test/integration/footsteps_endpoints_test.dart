import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:yget001_server/src/generated/protocol.dart';
import 'package:yget001_server/src/seed/seed_data.dart';
import 'package:yget001_server/src/seed/seed_service.dart';
import 'package:yget001_server/src/seed/seed_validator.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  test('SeedValidator passes all 5 Hyderabad monuments with full provenance', () {
    final errors = SeedValidator.validate(SeedData.buildBundles());
    expect(errors, isEmpty);
  });

  withServerpod('Given seeded Footsteps of Time backend', (sessionBuilder, endpoints) {
    setUp(() async {
      final session = sessionBuilder.build();
      await SeedService.ensureSeeded(session);
    });

    test('health ping reports 5 verified places', () async {
      final status = await endpoints.health.ping(sessionBuilder);
      expect(status.status, 'ok');
      expect(status.placeCount, 5);
    });

    test('listPlaces returns seeded Hyderabad monuments sorted by distance', () async {
      final res = await endpoints.place.listPlaces(
        sessionBuilder,
        lat: 17.3616,
        lng: 78.4747,
      );
      expect(res.total, 5);
      expect(res.items.first.place.slug, 'charminar');
    });

    test('getPlaceBundle returns real archival series and sourced condition', () async {
      final bundle = await endpoints.place.getPlaceBundle(
        sessionBuilder,
        'charminar',
      );
      expect(bundle.assets.length, greaterThanOrEqualTo(4));
      expect(bundle.assets.first.yearSort, 1880);
      expect(
        bundle.assets.first.assetBadge,
        AssetBadge.authenticArchivalPhotograph,
      );
      expect(bundle.conditionRecord?.status, ConditionStatus.needsAttention);
      expect(bundle.preventionMeasures, isNotEmpty);
    });

    test('guide returns grounded citations without requiring external AI key', () async {
      final bundle = await endpoints.place.getPlaceBundle(
        sessionBuilder,
        'charminar',
      );
      final answer = await endpoints.guide.askGuide(
        sessionBuilder,
        placeId: bundle.place.id!,
        question: 'What changed between 1880 and today?',
      );
      expect(answer.badgeLabel, 'AI-generated from sourced records');
      expect(answer.citations, isNotEmpty);
    });

    test('emergencyNumbers returns India helplines deterministically', () async {
      final nums = await endpoints.emergency.getEmergencyNumbers(sessionBuilder);
      expect(nums.map((n) => n.number), containsAll(['112', '100', '101', '108']));
    });

    test('NEGATIVE RBAC: unauthenticated caller rejected by authority dashboard', () async {
      final unauthed = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.unauthenticated(),
      );
      await expectLater(
        endpoints.authority.getAuthorityDashboard(unauthed),
        throwsA(isA<AppApiException>()),
      );
    });

    test('NEGATIVE RBAC: citizen role rejected by authority dashboard', () async {
      final citizen = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'citizen-test-1',
          {Scope('user')},
        ),
      );
      await expectLater(
        endpoints.authority.getAuthorityDashboard(citizen),
        throwsA(
          isA<AppApiException>().having((e) => e.code, 'code', ApiErrorCode.forbidden),
        ),
      );
    });

    test('RBAC: authority role accesses dashboard and updates report status with audit log', () async {
      final citizen = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'citizen-reporter-1',
          {Scope('user')},
        ),
      );
      final authority = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'authority-officer-1',
          {Scope('authority')},
        ),
      );
      final bundle = await endpoints.place.getPlaceBundle(
        sessionBuilder,
        'charminar',
      );
      final report = await endpoints.report.submitDamageReport(
        citizen,
        placeId: bundle.place.id!,
        category: DamageCategory.cracks,
        description: 'Observed hairline lime-plaster crack near lower west pier.',
      );
      expect(report.status, DamageReportStatus.submitted);

      final dash = await endpoints.authority.getAuthorityDashboard(
        authority,
        selectedPlaceId: bundle.place.id,
      );
      expect(dash.openReportsCount, greaterThanOrEqualTo(1));

      final updated = await endpoints.authority.updateReportStatus(
        authority,
        reportId: report.id!,
        newStatus: DamageReportStatus.underReview,
        officialNote: 'Scheduled inspection.',
      );
      expect(updated.status, DamageReportStatus.underReview);

      final logs = await endpoints.authority.getAuditLog(authority);
      expect(logs.total, greaterThanOrEqualTo(1));
    });

    test('moderation keeps newly submitted memory hidden until approved', () async {
      final citizen = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'citizen-mem-1',
          {Scope('user')},
        ),
      );
      final mod = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'mod-1',
          {Scope('moderator')},
        ),
      );
      final bundle = await endpoints.place.getPlaceBundle(
        sessionBuilder,
        'paigah-tombs',
      );
      final mem = await endpoints.memory.submitMemory(
        citizen,
        placeId: bundle.place.id!,
        title: 'Quiet afternoon near the jali',
        description: 'Remember visiting the stucco screens with my history club.',
        attributionPreference: AttributionPreference.publicName,
        displayName: 'Demo Citizen',
      );
      expect(mem.moderationStatus, ModerationStatus.pending);

      final beforeApprove = await endpoints.memory.listMemories(
        sessionBuilder,
        placeId: bundle.place.id,
      );
      expect(beforeApprove.items.any((m) => m.id == mem.id), isFalse);

      await endpoints.authority.moderateMemory(
        mod,
        memoryId: mem.id!,
        newStatus: ModerationStatus.approved,
      );
      final afterApprove = await endpoints.memory.listMemories(
        sessionBuilder,
        placeId: bundle.place.id,
      );
      expect(afterApprove.items.any((m) => m.id == mem.id), isTrue);
    });
  });
}
