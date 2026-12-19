/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RouteCache
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RouteCache._({
    this.id,
    required this.cacheKey,
    required this.routeJson,
    DateTime? fetchedAt,
    required this.expiresAt,
  }) : fetchedAt = fetchedAt ?? DateTime.now();

  factory RouteCache({
    int? id,
    required String cacheKey,
    required String routeJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) = _RouteCacheImpl;

  factory RouteCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteCache(
      id: jsonSerialization['id'] as int?,
      cacheKey: jsonSerialization['cacheKey'] as String,
      routeJson: jsonSerialization['routeJson'] as String,
      fetchedAt: jsonSerialization['fetchedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['fetchedAt']),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String cacheKey;

  String routeJson;

  DateTime fetchedAt;

  DateTime expiresAt;

  /// Returns a shallow copy of this [RouteCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RouteCache copyWith({
    int? id,
    String? cacheKey,
    String? routeJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'routeJson': routeJson,
      'fetchedAt': fetchedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'routeJson': routeJson,
      'fetchedAt': fetchedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RouteCacheImpl extends RouteCache {
  _RouteCacheImpl({
    int? id,
    required String cacheKey,
    required String routeJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         cacheKey: cacheKey,
         routeJson: routeJson,
         fetchedAt: fetchedAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [RouteCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RouteCache copyWith({
    Object? id = _Undefined,
    String? cacheKey,
    String? routeJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  }) {
    return RouteCache(
      id: id is int? ? id : this.id,
      cacheKey: cacheKey ?? this.cacheKey,
      routeJson: routeJson ?? this.routeJson,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
