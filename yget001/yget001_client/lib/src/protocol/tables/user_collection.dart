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

abstract class UserCollection
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserCollection._({
    this.id,
    required this.ownerUserId,
    required this.name,
    required this.description,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory UserCollection({
    int? id,
    required String ownerUserId,
    required String name,
    required String description,
    DateTime? createdAt,
  }) = _UserCollectionImpl;

  factory UserCollection.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserCollection(
      id: jsonSerialization['id'] as int?,
      ownerUserId: jsonSerialization['ownerUserId'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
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

  String name;

  String description;

  DateTime createdAt;

  /// Returns a shallow copy of this [UserCollection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserCollection copyWith({
    int? id,
    String? ownerUserId,
    String? name,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserCollection',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'name': name,
      'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserCollection',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'name': name,
      'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserCollectionImpl extends UserCollection {
  _UserCollectionImpl({
    int? id,
    required String ownerUserId,
    required String name,
    required String description,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ownerUserId: ownerUserId,
         name: name,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserCollection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserCollection copyWith({
    Object? id = _Undefined,
    String? ownerUserId,
    String? name,
    String? description,
    DateTime? createdAt,
  }) {
    return UserCollection(
      id: id is int? ? id : this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
