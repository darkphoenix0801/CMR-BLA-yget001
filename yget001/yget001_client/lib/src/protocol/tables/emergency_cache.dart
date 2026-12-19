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

abstract class EmergencyCache
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EmergencyCache._({
    this.id,
    required this.queryKey,
    required this.resultsJson,
    DateTime? fetchedAt,
    required this.expiresAt,
  }) : fetchedAt = fetchedAt ?? DateTime.now();

  factory EmergencyCache({
    int? id,
    required String queryKey,
    required String resultsJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) = _EmergencyCacheImpl;

  factory EmergencyCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return EmergencyCache(
      id: jsonSerialization['id'] as int?,
      queryKey: jsonSerialization['queryKey'] as String,
      resultsJson: jsonSerialization['resultsJson'] as String,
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

  String queryKey;

  String resultsJson;

  DateTime fetchedAt;

  DateTime expiresAt;

  /// Returns a shallow copy of this [EmergencyCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EmergencyCache copyWith({
    int? id,
    String? queryKey,
    String? resultsJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EmergencyCache',
      if (id != null) 'id': id,
      'queryKey': queryKey,
      'resultsJson': resultsJson,
      'fetchedAt': fetchedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EmergencyCache',
      if (id != null) 'id': id,
      'queryKey': queryKey,
      'resultsJson': resultsJson,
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

class _EmergencyCacheImpl extends EmergencyCache {
  _EmergencyCacheImpl({
    int? id,
    required String queryKey,
    required String resultsJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         queryKey: queryKey,
         resultsJson: resultsJson,
         fetchedAt: fetchedAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [EmergencyCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EmergencyCache copyWith({
    Object? id = _Undefined,
    String? queryKey,
    String? resultsJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  }) {
    return EmergencyCache(
      id: id is int? ? id : this.id,
      queryKey: queryKey ?? this.queryKey,
      resultsJson: resultsJson ?? this.resultsJson,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
