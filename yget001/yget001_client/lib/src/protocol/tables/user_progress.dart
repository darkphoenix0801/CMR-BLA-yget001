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

abstract class UserProgress
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProgress._({
    this.id,
    required this.ownerUserId,
    required this.journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) : currentStopOrder = currentStopOrder ?? 1,
       completedStopIdsCsv = completedStopIdsCsv ?? '',
       isPaused = isPaused ?? false,
       startedAt = startedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProgress({
    int? id,
    required String ownerUserId,
    required int journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) = _UserProgressImpl;

  factory UserProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProgress(
      id: jsonSerialization['id'] as int?,
      ownerUserId: jsonSerialization['ownerUserId'] as String,
      journeyId: jsonSerialization['journeyId'] as int,
      currentStopOrder: jsonSerialization['currentStopOrder'] as int?,
      completedStopIdsCsv: jsonSerialization['completedStopIdsCsv'] as String?,
      isPaused: jsonSerialization['isPaused'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPaused']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ownerUserId;

  int journeyId;

  int currentStopOrder;

  String completedStopIdsCsv;

  bool isPaused;

  DateTime startedAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProgress copyWith({
    int? id,
    String? ownerUserId,
    int? journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProgress',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'journeyId': journeyId,
      'currentStopOrder': currentStopOrder,
      'completedStopIdsCsv': completedStopIdsCsv,
      'isPaused': isPaused,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProgress',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'journeyId': journeyId,
      'currentStopOrder': currentStopOrder,
      'completedStopIdsCsv': completedStopIdsCsv,
      'isPaused': isPaused,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProgressImpl extends UserProgress {
  _UserProgressImpl({
    int? id,
    required String ownerUserId,
    required int journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         ownerUserId: ownerUserId,
         journeyId: journeyId,
         currentStopOrder: currentStopOrder,
         completedStopIdsCsv: completedStopIdsCsv,
         isPaused: isPaused,
         startedAt: startedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProgress copyWith({
    Object? id = _Undefined,
    String? ownerUserId,
    int? journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) {
    return UserProgress(
      id: id is int? ? id : this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      journeyId: journeyId ?? this.journeyId,
      currentStopOrder: currentStopOrder ?? this.currentStopOrder,
      completedStopIdsCsv: completedStopIdsCsv ?? this.completedStopIdsCsv,
      isPaused: isPaused ?? this.isPaused,
      startedAt: startedAt ?? this.startedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
