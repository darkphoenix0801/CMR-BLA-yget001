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
import '../enums/prevention_category.dart' as _ikj8ii99;
import '../enums/prevention_priority.dart' as _iqtjejfz;
import '../enums/prevention_status.dart' as _ilyuggoq;
import '../enums/review_state.dart' as _iqo0f1rs;

abstract class PreventionMeasure
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PreventionMeasure._({
    this.id,
    required this.placeId,
    required this.category,
    required this.title,
    required this.description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    required this.responsibleDepartment,
    required this.sourceName,
    required this.sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) : priority = priority ?? _iqtjejfz.PreventionPriority.medium,
       status = status ?? _ilyuggoq.PreventionStatus.planned,
       reviewState = reviewState ?? _iqo0f1rs.ReviewState.pendingOfficialReview,
       updatedAt = updatedAt ?? DateTime.now();

  factory PreventionMeasure({
    int? id,
    required int placeId,
    required _ikj8ii99.PreventionCategory category,
    required String title,
    required String description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    required String responsibleDepartment,
    required String sourceName,
    required String sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) = _PreventionMeasureImpl;

  factory PreventionMeasure.fromJson(Map<String, dynamic> jsonSerialization) {
    return PreventionMeasure(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      category: _ikj8ii99.PreventionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      priority: jsonSerialization['priority'] == null
          ? null
          : _iqtjejfz.PreventionPriority.fromJson(
              (jsonSerialization['priority'] as String),
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ilyuggoq.PreventionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      responsibleDepartment:
          jsonSerialization['responsibleDepartment'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      reviewState: jsonSerialization['reviewState'] == null
          ? null
          : _iqo0f1rs.ReviewState.fromJson(
              (jsonSerialization['reviewState'] as String),
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  _ikj8ii99.PreventionCategory category;

  String title;

  String description;

  _iqtjejfz.PreventionPriority priority;

  _ilyuggoq.PreventionStatus status;

  String responsibleDepartment;

  String sourceName;

  String sourceUrl;

  _iqo0f1rs.ReviewState reviewState;

  DateTime updatedAt;

  /// Returns a shallow copy of this [PreventionMeasure]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PreventionMeasure copyWith({
    int? id,
    int? placeId,
    _ikj8ii99.PreventionCategory? category,
    String? title,
    String? description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    String? responsibleDepartment,
    String? sourceName,
    String? sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PreventionMeasure',
      if (id != null) 'id': id,
      'placeId': placeId,
      'category': category.toJson(),
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'responsibleDepartment': responsibleDepartment,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'reviewState': reviewState.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PreventionMeasure',
      if (id != null) 'id': id,
      'placeId': placeId,
      'category': category.toJson(),
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'responsibleDepartment': responsibleDepartment,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'reviewState': reviewState.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PreventionMeasureImpl extends PreventionMeasure {
  _PreventionMeasureImpl({
    int? id,
    required int placeId,
    required _ikj8ii99.PreventionCategory category,
    required String title,
    required String description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    required String responsibleDepartment,
    required String sourceName,
    required String sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         placeId: placeId,
         category: category,
         title: title,
         description: description,
         priority: priority,
         status: status,
         responsibleDepartment: responsibleDepartment,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         reviewState: reviewState,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PreventionMeasure]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PreventionMeasure copyWith({
    Object? id = _Undefined,
    int? placeId,
    _ikj8ii99.PreventionCategory? category,
    String? title,
    String? description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    String? responsibleDepartment,
    String? sourceName,
    String? sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) {
    return PreventionMeasure(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      responsibleDepartment:
          responsibleDepartment ?? this.responsibleDepartment,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      reviewState: reviewState ?? this.reviewState,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
