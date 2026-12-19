import 'package:serverpod/serverpod.dart';

import '../core/auth_helper.dart';
import '../core/validators.dart';
import '../generated/protocol.dart';

class CollectionEndpoint extends Endpoint {
  Future<List<UserCollection>> getMyCollections(Session session) async {
    final userId = AuthHelper.requireUserId(session);
    return UserCollection.db.find(
      session,
      where: (t) => t.ownerUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<UserCollection> createCollection(
    Session session, {
    required String name,
    String description = '',
  }) async {
    final userId = AuthHelper.requireUserId(session);
    return UserCollection.db.insertRow(
      session,
      UserCollection(
        ownerUserId: userId,
        name: Validators.requireNonEmpty(name, field: 'name', minLength: 2, maxLength: 80),
        description: Validators.optionalTrimmed(
              description,
              field: 'description',
              maxLength: 300,
            ) ??
            '',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<SavedDiscovery>> getMySaved(Session session) async {
    final userId = AuthHelper.requireUserId(session);
    return SavedDiscovery.db.find(
      session,
      where: (t) => t.ownerUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<SavedDiscovery> saveDiscovery(
    Session session, {
    required TargetEntityType targetType,
    required int targetId,
    int? collectionId,
    String? note,
  }) async {
    final userId = AuthHelper.requireUserId(session);
    final existing = await SavedDiscovery.db.findFirstRow(
      session,
      where: (t) =>
          t.ownerUserId.equals(userId) &
          t.targetType.equals(targetType) &
          t.targetId.equals(targetId),
    );
    if (existing != null) {
      return SavedDiscovery.db.updateRow(
        session,
        existing.copyWith(
          collectionId: collectionId ?? existing.collectionId,
          note: Validators.optionalTrimmed(note, field: 'note', maxLength: 400) ??
              existing.note,
        ),
      );
    }
    return SavedDiscovery.db.insertRow(
      session,
      SavedDiscovery(
        ownerUserId: userId,
        collectionId: collectionId,
        targetType: targetType,
        targetId: targetId,
        note: Validators.optionalTrimmed(note, field: 'note', maxLength: 400),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<bool> removeSavedDiscovery(Session session, int savedId) async {
    final userId = AuthHelper.requireUserId(session);
    final row = await SavedDiscovery.db.findById(session, savedId);
    if (row == null) return false;
    if (row.ownerUserId != userId) {
      throw AppApiException(
        code: ApiErrorCode.forbidden,
        message: 'You can only remove your own saved items.',
      );
    }
    await SavedDiscovery.db.deleteRow(session, row);
    return true;
  }

  Future<ProfileSummaryDto> getMyProfileSummary(Session session) async {
    final userId = AuthHelper.requireUserId(session);
    final role = await AuthHelper.getUserRole(session, userId);
    final roleRow = await UserRole.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    return ProfileSummaryDto(
      authUserId: userId,
      role: role,
      department: roleRow?.department,
      savedCount: await SavedDiscovery.db.count(
        session,
        where: (t) => t.ownerUserId.equals(userId),
      ),
      collectionCount: await UserCollection.db.count(
        session,
        where: (t) => t.ownerUserId.equals(userId),
      ),
      memoriesSubmitted: await Memory.db.count(
        session,
        where: (t) => t.authorUserId.equals(userId),
      ),
      pinsSubmitted: await PlacePin.db.count(
        session,
        where: (t) => t.creatorUserId.equals(userId),
      ),
      damageReportsSubmitted: await DamageReport.db.count(
        session,
        where: (t) => t.reporterUserId.equals(userId),
      ),
      journeysStarted: await UserProgress.db.count(
        session,
        where: (t) => t.ownerUserId.equals(userId),
      ),
    );
  }

  /// User-controlled deletion of personal app data (GDPR-style privacy control).
  Future<bool> deleteMyAccountData(Session session) async {
    final userId = AuthHelper.requireUserId(session);
    await SavedDiscovery.db.deleteWhere(
      session,
      where: (t) => t.ownerUserId.equals(userId),
    );
    await UserCollection.db.deleteWhere(
      session,
      where: (t) => t.ownerUserId.equals(userId),
    );
    await UserProgress.db.deleteWhere(
      session,
      where: (t) => t.ownerUserId.equals(userId),
    );
    await Memory.db.deleteWhere(
      session,
      where: (t) => t.authorUserId.equals(userId),
    );
    await PlacePin.db.deleteWhere(
      session,
      where: (t) => t.creatorUserId.equals(userId),
    );
    return true;
  }
}
