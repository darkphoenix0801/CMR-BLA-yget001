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

abstract class GuideFeedback
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuideFeedback._({
    this.id,
    this.userId,
    required this.placeId,
    required this.question,
    required this.answerSnippet,
    required this.citedIdsCsv,
    required this.isHelpful,
    required this.modelVersion,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GuideFeedback({
    int? id,
    String? userId,
    required int placeId,
    required String question,
    required String answerSnippet,
    required String citedIdsCsv,
    required bool isHelpful,
    required String modelVersion,
    DateTime? createdAt,
  }) = _GuideFeedbackImpl;

  factory GuideFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuideFeedback(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String?,
      placeId: jsonSerialization['placeId'] as int,
      question: jsonSerialization['question'] as String,
      answerSnippet: jsonSerialization['answerSnippet'] as String,
      citedIdsCsv: jsonSerialization['citedIdsCsv'] as String,
      isHelpful: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isHelpful'],
      ),
      modelVersion: jsonSerialization['modelVersion'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String? userId;

  int placeId;

  String question;

  String answerSnippet;

  String citedIdsCsv;

  bool isHelpful;

  String modelVersion;

  DateTime createdAt;

  /// Returns a shallow copy of this [GuideFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuideFeedback copyWith({
    int? id,
    String? userId,
    int? placeId,
    String? question,
    String? answerSnippet,
    String? citedIdsCsv,
    bool? isHelpful,
    String? modelVersion,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuideFeedback',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'placeId': placeId,
      'question': question,
      'answerSnippet': answerSnippet,
      'citedIdsCsv': citedIdsCsv,
      'isHelpful': isHelpful,
      'modelVersion': modelVersion,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuideFeedback',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'placeId': placeId,
      'question': question,
      'answerSnippet': answerSnippet,
      'citedIdsCsv': citedIdsCsv,
      'isHelpful': isHelpful,
      'modelVersion': modelVersion,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuideFeedbackImpl extends GuideFeedback {
  _GuideFeedbackImpl({
    int? id,
    String? userId,
    required int placeId,
    required String question,
    required String answerSnippet,
    required String citedIdsCsv,
    required bool isHelpful,
    required String modelVersion,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         placeId: placeId,
         question: question,
         answerSnippet: answerSnippet,
         citedIdsCsv: citedIdsCsv,
         isHelpful: isHelpful,
         modelVersion: modelVersion,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GuideFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuideFeedback copyWith({
    Object? id = _Undefined,
    Object? userId = _Undefined,
    int? placeId,
    String? question,
    String? answerSnippet,
    String? citedIdsCsv,
    bool? isHelpful,
    String? modelVersion,
    DateTime? createdAt,
  }) {
    return GuideFeedback(
      id: id is int? ? id : this.id,
      userId: userId is String? ? userId : this.userId,
      placeId: placeId ?? this.placeId,
      question: question ?? this.question,
      answerSnippet: answerSnippet ?? this.answerSnippet,
      citedIdsCsv: citedIdsCsv ?? this.citedIdsCsv,
      isHelpful: isHelpful ?? this.isHelpful,
      modelVersion: modelVersion ?? this.modelVersion,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
