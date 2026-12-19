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
import '../enums/target_entity_type.dart' as _i47biv13;

abstract class SavedDiscovery
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavedDiscovery._({
    this.id,
    required this.ownerUserId,
    this.collectionId,
    required this.targetType,
    required this.targetId,
    this.note,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SavedDiscovery({
    int? id,
    required String ownerUserId,
    int? collectionId,
    required _i47biv13.TargetEntityType targetType,
    required int targetId,
    String? note,
    DateTime? createdAt,
  }) = _SavedDiscoveryImpl;

  factory SavedDiscovery.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedDiscovery(
      id: jsonSerialization['id'] as int?,
      ownerUserId: jsonSerialization['ownerUserId'] as String,
      collectionId: jsonSerialization['collectionId'] as int?,
      targetType: _i47biv13.TargetEntityType.fromJson(
        (jsonSerialization['targetType'] as String),
      ),
      targetId: jsonSerialization['targetId'] as int,
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ownerUserId;

  int? collectionId;

  _i47biv13.TargetEntityType targetType;

  int targetId;

  String? note;

  DateTime createdAt;

  /// Returns a shallow copy of this [SavedDiscovery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavedDiscovery copyWith({
    int? id,
    String? ownerUserId,
    int? collectionId,
    _i47biv13.TargetEntityType? targetType,
    int? targetId,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedDiscovery',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      if (collectionId != null) 'collectionId': collectionId,
      'targetType': targetType.toJson(),
      'targetId': targetId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedDiscovery',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      if (collectionId != null) 'collectionId': collectionId,
      'targetType': targetType.toJson(),
      'targetId': targetId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedDiscoveryImpl extends SavedDiscovery {
  _SavedDiscoveryImpl({
    int? id,
    required String ownerUserId,
    int? collectionId,
    required _i47biv13.TargetEntityType targetType,
    required int targetId,
    String? note,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ownerUserId: ownerUserId,
         collectionId: collectionId,
         targetType: targetType,
         targetId: targetId,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavedDiscovery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavedDiscovery copyWith({
    Object? id = _Undefined,
    String? ownerUserId,
    Object? collectionId = _Undefined,
    _i47biv13.TargetEntityType? targetType,
    int? targetId,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return SavedDiscovery(
      id: id is int? ? id : this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      collectionId: collectionId is int? ? collectionId : this.collectionId,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
