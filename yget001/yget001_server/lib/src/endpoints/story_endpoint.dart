import 'package:serverpod/serverpod.dart';

import '../core/validators.dart';
import '../generated/protocol.dart';

class StoryEndpoint extends Endpoint {
  Future<PaginatedStoriesDto> listStories(
    Session session, {
    StoryCategory? category,
    int? placeId,
    String? query,
    int? limit,
    int? offset,
  }) async {
    final safeLimit = Validators.clampLimit(limit);
    final safeOffset = Validators.clampOffset(offset);
    final all = await Story.db.find(
      session,
      where: (t) {
        Expression expr = t.isPublished.equals(true);
        if (category != null) expr = expr & t.category.equals(category);
        if (placeId != null) expr = expr & t.placeId.equals(placeId);
        return expr;
      },
      orderBy: (t) => t.id,
    );
    final q = query?.trim().toLowerCase() ?? '';
    final filtered = q.isEmpty
        ? all
        : all
            .where((s) =>
                '${s.title} ${s.summary} ${s.bodyMarkdown}'.toLowerCase().contains(q))
            .toList();

    return PaginatedStoriesDto(
      items: filtered.skip(safeOffset).take(safeLimit).toList(),
      total: filtered.length,
      limit: safeLimit,
      offset: safeOffset,
    );
  }

  Future<Story> getStory(Session session, int storyId) async {
    final story = await Story.db.findById(session, storyId);
    if (story == null || !story.isPublished) {
      throw AppApiException(
        code: ApiErrorCode.notFound,
        message: 'Story not found.',
      );
    }
    return story;
  }
}
