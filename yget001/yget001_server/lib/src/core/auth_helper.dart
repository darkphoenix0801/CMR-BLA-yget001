import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Server-side authentication and role-based access control helper.
/// Authority and Moderator roles are read strictly from PostgreSQL (`user_role`)
/// or Serverpod scopes — never self-assigned by clients.
class AuthHelper {
  AuthHelper._();

  static String? currentUserId(Session session) {
    final auth = session.authenticated;
    if (auth == null) return null;
    return auth.userIdentifier;
  }

  static String actorKey(Session session) {
    return currentUserId(session) ?? 'anonymous';
  }

  static String requireUserId(Session session) {
    final id = currentUserId(session);
    if (id == null || id.isEmpty) {
      throw AppApiException(
        code: ApiErrorCode.unauthorized,
        message: 'Please sign in to perform this action.',
      );
    }
    return id;
  }

  static Future<AppRole> getUserRole(Session session, String userId) async {
    final auth = session.authenticated;
    if (auth != null) {
      if (auth.scopes.contains(Scope('authority')) ||
          auth.scopes.contains(Scope.admin)) {
        return AppRole.authority;
      }
      if (auth.scopes.contains(Scope('moderator'))) {
        return AppRole.moderator;
      }
    }
    final row = await UserRole.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    return row?.role ?? AppRole.citizen;
  }

  /// Ensures caller is authenticated AND has one of [allowedRoles].
  static Future<({String userId, AppRole role})> requireAnyRole(
    Session session,
    Set<AppRole> allowedRoles,
  ) async {
    final userId = requireUserId(session);
    final role = await getUserRole(session, userId);
    if (!allowedRoles.contains(role)) {
      throw AppApiException(
        code: ApiErrorCode.forbidden,
        message:
            'Restricted: this action requires ${allowedRoles.map((r) => r.name).join(' or ')} role.',
      );
    }
    return (userId: userId, role: role);
  }
}
