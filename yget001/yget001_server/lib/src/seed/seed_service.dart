import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'seed_data.dart';
import 'seed_validator.dart';

/// Idempotent database seeder invoked on server startup (only when tables are empty)
/// or explicitly inside integration tests.
class SeedService {
  SeedService._();

  static Future<void> ensureSeeded(Session session) async {
    final existingCount = await Place.db.count(session);
    if (existingCount > 0) return;

    final bundles = SeedData.buildBundles();
    final errors = SeedValidator.validate(bundles);
    if (errors.isNotEmpty) {
      throw StateError('Seed validation failed:\n${errors.join('\n')}');
    }

    final slugToPlaceId = <String, int>{};

    for (final b in bundles) {
      final insertedPlace = await Place.db.insertRow(session, b.place);
      final placeId = insertedPlace.id!;
      slugToPlaceId[insertedPlace.slug] = placeId;

      for (final a in b.assets) {
        await HistoricalAsset.db.insertRow(session, a.copyWith(placeId: placeId));
      }
      for (final s in b.stories) {
        await Story.db.insertRow(session, s.copyWith(placeId: placeId));
      }
      for (final e in b.timelineEvents) {
        await TimelineEvent.db.insertRow(session, e.copyWith(placeId: placeId));
      }
      for (final d in b.hiddenDetails) {
        await HiddenDetail.db.insertRow(session, d.copyWith(placeId: placeId));
      }
      for (final m in b.sampleMemories) {
        await Memory.db.insertRow(session, m.copyWith(placeId: placeId));
      }
      await ConditionRecord.db.insertRow(
        session,
        b.conditionRecord.copyWith(placeId: placeId),
      );
      for (final p in b.preventionMeasures) {
        await PreventionMeasure.db.insertRow(
          session,
          p.copyWith(placeId: placeId),
        );
      }
    }

    final journeys = SeedData.buildJourneys();
    for (final j in journeys) {
      final insertedJourney = await Journey.db.insertRow(session, j.journey);
      final jId = insertedJourney.id!;
      var order = 1;
      for (final stop in j.stops) {
        final pId = slugToPlaceId[stop.slug];
        if (pId == null) continue;
        await JourneyStop.db.insertRow(
          session,
          JourneyStop(
            journeyId: jId,
            placeId: pId,
            stopOrder: order++,
            introNote: stop.intro,
          ),
        );
      }
    }

    session.log(
      'Seeded ${bundles.length} verified Hyderabad monuments and ${journeys.length} journeys.',
    );
  }
}
