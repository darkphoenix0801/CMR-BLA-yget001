import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ConditionService {
  ConditionService._();

  static Future<ConditionRecord?> getCurrentRecord(
    Session session,
    int placeId,
  ) async {
    return ConditionRecord.db.findFirstRow(
      session,
      where: (t) => t.placeId.equals(placeId) & t.isCurrent.equals(true),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  static Future<ConditionRecord> getCurrentOrUnknown(
    Session session,
    int placeId,
  ) async {
    final existing = await getCurrentRecord(session, placeId);
    if (existing != null) return existing;
    return ConditionRecord(
      placeId: placeId,
      status: ConditionStatus.unknown,
      summary:
          'No cited official or published condition assessment is recorded yet. Status defaults to Unknown.',
      sourceName: 'No cited source yet',
      sourceUrl: 'https://asi.nic.in/',
      assessedDate: 'Unassessed',
      assessedBy: 'System default',
      isCurrent: true,
    );
  }

  static Future<List<ConditionRecord>> listHistory(
    Session session,
    int placeId,
  ) {
    return ConditionRecord.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  static Future<List<PreventionMeasure>> getPreventionMeasures(
    Session session,
    int placeId,
  ) {
    return PreventionMeasure.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  static List<VisitorAdvisoryDto> getVisitorAdvisories(Place place) {
    return [
      VisitorAdvisoryDto(
        title: 'Do not touch carved stucco or granite reliefs',
        detail:
            'Skin oils, leaning, and abrasion accelerate flaking on historic lime plaster and delicate jali screens.',
        sourceLabel: 'General conservation advisory',
        sourceUrl: 'https://asi.nic.in/',
      ),
      VisitorAdvisoryDto(
        title: 'Never climb parapets or restricted ruins',
        detail:
            'Stay within marked pedestrian paths to protect both fragile masonry and personal safety.',
        sourceLabel: 'General conservation advisory',
        sourceUrl: 'https://asi.nic.in/',
      ),
      VisitorAdvisoryDto(
        title: 'Keep distance from weathered or cordoned sections',
        detail:
            place.hazards ??
            'Follow on-site barriers and official heritage department signage.',
        sourceLabel: place.sourceName,
        sourceUrl: place.sourceUrl,
      ),
      VisitorAdvisoryDto(
        title: 'Report visible damage responsibly',
        detail:
            'Use Report an Issue to document cracks, seepage, vegetation growth, or vandalism for moderator and authority review.',
        sourceLabel: 'Footsteps of Time civic workflow',
      ),
    ];
  }
}
