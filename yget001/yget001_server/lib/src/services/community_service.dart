import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class CommunityService {
  CommunityService._();

  static Future<PaginatedMemoriesDto> listApprovedMemories(
    Session session, {
    int? placeId,
    required int limit,
    required int offset,
  }) async {
    final whereClause = placeId != null
        ? (MemoryTable t) =>
            t.placeId.equals(placeId) &
            t.moderationStatus.equals(ModerationStatus.approved)
        : (MemoryTable t) =>
            t.moderationStatus.equals(ModerationStatus.approved);

    final total = await Memory.db.count(session, where: whereClause);
    final items = await Memory.db.find(
      session,
      where: whereClause,
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
      offset: offset,
    );
    return PaginatedMemoriesDto(
      items: items,
      total: total,
      limit: limit,
      offset: offset,
    );
  }

  static Future<PaginatedPinsDto> listApprovedPins(
    Session session, {
    required int limit,
    required int offset,
  }) async {
    final total = await PlacePin.db.count(
      session,
      where: (t) => t.moderationStatus.equals(ModerationStatus.approved),
    );
    final items = await PlacePin.db.find(
      session,
      where: (t) => t.moderationStatus.equals(ModerationStatus.approved),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
      offset: offset,
    );
    return PaginatedPinsDto(
      items: items,
      total: total,
      limit: limit,
      offset: offset,
    );
  }
}
