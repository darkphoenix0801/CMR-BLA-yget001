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

abstract class ContentReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContentReport._({
    this.id,
    required this.reporterUserId,
    required this.targetType,
    required this.targetId,
    required this.reason,
    this.details,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ContentReport({
    int? id,
    required String reporterUserId,
    required _i47biv13.TargetEntityType targetType,
    required int targetId,
    required String reason,
    String? details,
    DateTime? createdAt,
  }) = _ContentReportImpl;

  factory ContentReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContentReport(
      id: jsonSerialization['id'] as int?,
      reporterUserId: jsonSerialization['reporterUserId'] as String,
      targetType: _i47biv13.TargetEntityType.fromJson(
        (jsonSerialization['targetType'] as String),
      ),
      targetId: jsonSerialization['targetId'] as int,
      reason: jsonSerialization['reason'] as String,
      details: jsonSerialization['details'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String reporterUserId;

  _i47biv13.TargetEntityType targetType;

  int targetId;

  String reason;

  String? details;

  DateTime createdAt;

  /// Returns a shallow copy of this [ContentReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContentReport copyWith({
    int? id,
    String? reporterUserId,
    _i47biv13.TargetEntityType? targetType,
    int? targetId,
    String? reason,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContentReport',
      if (id != null) 'id': id,
      'reporterUserId': reporterUserId,
      'targetType': targetType.toJson(),
      'targetId': targetId,
      'reason': reason,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContentReport',
      if (id != null) 'id': id,
      'reporterUserId': reporterUserId,
      'targetType': targetType.toJson(),
      'targetId': targetId,
      'reason': reason,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContentReportImpl extends ContentReport {
  _ContentReportImpl({
    int? id,
    required String reporterUserId,
    required _i47biv13.TargetEntityType targetType,
    required int targetId,
    required String reason,
    String? details,
    DateTime? createdAt,
  }) : super._(
         id: id,
         reporterUserId: reporterUserId,
         targetType: targetType,
         targetId: targetId,
         reason: reason,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ContentReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContentReport copyWith({
    Object? id = _Undefined,
    String? reporterUserId,
    _i47biv13.TargetEntityType? targetType,
    int? targetId,
    String? reason,
    Object? details = _Undefined,
    DateTime? createdAt,
  }) {
    return ContentReport(
      id: id is int? ? id : this.id,
      reporterUserId: reporterUserId ?? this.reporterUserId,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      reason: reason ?? this.reason,
      details: details is String? ? details : this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
