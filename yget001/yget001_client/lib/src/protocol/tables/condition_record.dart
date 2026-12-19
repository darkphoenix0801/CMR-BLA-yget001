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
import '../enums/condition_status.dart' as _ikfvgfe9;

abstract class ConditionRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConditionRecord._({
    this.id,
    required this.placeId,
    _ikfvgfe9.ConditionStatus? status,
    required this.summary,
    required this.sourceName,
    required this.sourceUrl,
    required this.assessedDate,
    required this.assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) : status = status ?? _ikfvgfe9.ConditionStatus.unknown,
       isCurrent = isCurrent ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory ConditionRecord({
    int? id,
    required int placeId,
    _ikfvgfe9.ConditionStatus? status,
    required String summary,
    required String sourceName,
    required String sourceUrl,
    required String assessedDate,
    required String assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) = _ConditionRecordImpl;

  factory ConditionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConditionRecord(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _ikfvgfe9.ConditionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      summary: jsonSerialization['summary'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      assessedDate: jsonSerialization['assessedDate'] as String,
      assessedBy: jsonSerialization['assessedBy'] as String,
      isCurrent: jsonSerialization['isCurrent'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCurrent']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  _ikfvgfe9.ConditionStatus status;

  String summary;

  String sourceName;

  String sourceUrl;

  String assessedDate;

  String assessedBy;

  bool isCurrent;

  DateTime createdAt;

  /// Returns a shallow copy of this [ConditionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConditionRecord copyWith({
    int? id,
    int? placeId,
    _ikfvgfe9.ConditionStatus? status,
    String? summary,
    String? sourceName,
    String? sourceUrl,
    String? assessedDate,
    String? assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConditionRecord',
      if (id != null) 'id': id,
      'placeId': placeId,
      'status': status.toJson(),
      'summary': summary,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'assessedDate': assessedDate,
      'assessedBy': assessedBy,
      'isCurrent': isCurrent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConditionRecord',
      if (id != null) 'id': id,
      'placeId': placeId,
      'status': status.toJson(),
      'summary': summary,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'assessedDate': assessedDate,
      'assessedBy': assessedBy,
      'isCurrent': isCurrent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConditionRecordImpl extends ConditionRecord {
  _ConditionRecordImpl({
    int? id,
    required int placeId,
    _ikfvgfe9.ConditionStatus? status,
    required String summary,
    required String sourceName,
    required String sourceUrl,
    required String assessedDate,
    required String assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         status: status,
         summary: summary,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         assessedDate: assessedDate,
         assessedBy: assessedBy,
         isCurrent: isCurrent,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConditionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConditionRecord copyWith({
    Object? id = _Undefined,
    int? placeId,
    _ikfvgfe9.ConditionStatus? status,
    String? summary,
    String? sourceName,
    String? sourceUrl,
    String? assessedDate,
    String? assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) {
    return ConditionRecord(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      status: status ?? this.status,
      summary: summary ?? this.summary,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      assessedDate: assessedDate ?? this.assessedDate,
      assessedBy: assessedBy ?? this.assessedBy,
      isCurrent: isCurrent ?? this.isCurrent,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
