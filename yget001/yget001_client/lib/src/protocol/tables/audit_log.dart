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

abstract class AuditLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditLog._({
    this.id,
    required this.actorUserId,
    required this.actorRole,
    required this.action,
    required this.targetType,
    required this.targetId,
    this.beforeJson,
    this.afterJson,
    this.note,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AuditLog({
    int? id,
    required String actorUserId,
    required String actorRole,
    required String action,
    required String targetType,
    required int targetId,
    String? beforeJson,
    String? afterJson,
    String? note,
    DateTime? createdAt,
  }) = _AuditLogImpl;

  factory AuditLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditLog(
      id: jsonSerialization['id'] as int?,
      actorUserId: jsonSerialization['actorUserId'] as String,
      actorRole: jsonSerialization['actorRole'] as String,
      action: jsonSerialization['action'] as String,
      targetType: jsonSerialization['targetType'] as String,
      targetId: jsonSerialization['targetId'] as int,
      beforeJson: jsonSerialization['beforeJson'] as String?,
      afterJson: jsonSerialization['afterJson'] as String?,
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

  String actorUserId;

  String actorRole;

  String action;

  String targetType;

  int targetId;

  String? beforeJson;

  String? afterJson;

  String? note;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditLog copyWith({
    int? id,
    String? actorUserId,
    String? actorRole,
    String? action,
    String? targetType,
    int? targetId,
    String? beforeJson,
    String? afterJson,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id,
      'actorUserId': actorUserId,
      'actorRole': actorRole,
      'action': action,
      'targetType': targetType,
      'targetId': targetId,
      if (beforeJson != null) 'beforeJson': beforeJson,
      if (afterJson != null) 'afterJson': afterJson,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id,
      'actorUserId': actorUserId,
      'actorRole': actorRole,
      'action': action,
      'targetType': targetType,
      'targetId': targetId,
      if (beforeJson != null) 'beforeJson': beforeJson,
      if (afterJson != null) 'afterJson': afterJson,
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

class _AuditLogImpl extends AuditLog {
  _AuditLogImpl({
    int? id,
    required String actorUserId,
    required String actorRole,
    required String action,
    required String targetType,
    required int targetId,
    String? beforeJson,
    String? afterJson,
    String? note,
    DateTime? createdAt,
  }) : super._(
         id: id,
         actorUserId: actorUserId,
         actorRole: actorRole,
         action: action,
         targetType: targetType,
         targetId: targetId,
         beforeJson: beforeJson,
         afterJson: afterJson,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditLog copyWith({
    Object? id = _Undefined,
    String? actorUserId,
    String? actorRole,
    String? action,
    String? targetType,
    int? targetId,
    Object? beforeJson = _Undefined,
    Object? afterJson = _Undefined,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return AuditLog(
      id: id is int? ? id : this.id,
      actorUserId: actorUserId ?? this.actorUserId,
      actorRole: actorRole ?? this.actorRole,
      action: action ?? this.action,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      beforeJson: beforeJson is String? ? beforeJson : this.beforeJson,
      afterJson: afterJson is String? ? afterJson : this.afterJson,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
