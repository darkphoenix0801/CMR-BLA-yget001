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

abstract class GuideCache
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuideCache._({
    this.id,
    required this.cacheKey,
    required this.responseJson,
    DateTime? createdAt,
    required this.expiresAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GuideCache({
    int? id,
    required String cacheKey,
    required String responseJson,
    DateTime? createdAt,
    required DateTime expiresAt,
  }) = _GuideCacheImpl;

  factory GuideCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuideCache(
      id: jsonSerialization['id'] as int?,
      cacheKey: jsonSerialization['cacheKey'] as String,
      responseJson: jsonSerialization['responseJson'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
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

  String responseJson;

  DateTime createdAt;

  DateTime expiresAt;

  /// Returns a shallow copy of this [GuideCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuideCache copyWith({
    int? id,
    String? cacheKey,
    String? responseJson,
    DateTime? createdAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuideCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'responseJson': responseJson,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuideCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'responseJson': responseJson,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuideCacheImpl extends GuideCache {
  _GuideCacheImpl({
    int? id,
    required String cacheKey,
    required String responseJson,
    DateTime? createdAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         cacheKey: cacheKey,
         responseJson: responseJson,
         createdAt: createdAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [GuideCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuideCache copyWith({
    Object? id = _Undefined,
    String? cacheKey,
    String? responseJson,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) {
    return GuideCache(
      id: id is int? ? id : this.id,
      cacheKey: cacheKey ?? this.cacheKey,
      responseJson: responseJson ?? this.responseJson,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
