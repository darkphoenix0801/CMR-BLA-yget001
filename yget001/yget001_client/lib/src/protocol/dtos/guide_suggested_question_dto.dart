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

abstract class GuideSuggestedQuestionDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuideSuggestedQuestionDto._({
    required this.prompt,
    required this.actionType,
    this.targetYear,
  });

  factory GuideSuggestedQuestionDto({
    required String prompt,
    required String actionType,
    int? targetYear,
  }) = _GuideSuggestedQuestionDtoImpl;

  factory GuideSuggestedQuestionDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return GuideSuggestedQuestionDto(
      prompt: jsonSerialization['prompt'] as String,
      actionType: jsonSerialization['actionType'] as String,
      targetYear: jsonSerialization['targetYear'] as int?,
    );
  }

  String prompt;

  String actionType;

  int? targetYear;

  /// Returns a shallow copy of this [GuideSuggestedQuestionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuideSuggestedQuestionDto copyWith({
    String? prompt,
    String? actionType,
    int? targetYear,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuideSuggestedQuestionDto',
      'prompt': prompt,
      'actionType': actionType,
      if (targetYear != null) 'targetYear': targetYear,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuideSuggestedQuestionDto',
      'prompt': prompt,
      'actionType': actionType,
      if (targetYear != null) 'targetYear': targetYear,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuideSuggestedQuestionDtoImpl extends GuideSuggestedQuestionDto {
  _GuideSuggestedQuestionDtoImpl({
    required String prompt,
    required String actionType,
    int? targetYear,
  }) : super._(
         prompt: prompt,
         actionType: actionType,
         targetYear: targetYear,
       );

  /// Returns a shallow copy of this [GuideSuggestedQuestionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuideSuggestedQuestionDto copyWith({
    String? prompt,
    String? actionType,
    Object? targetYear = _Undefined,
  }) {
    return GuideSuggestedQuestionDto(
      prompt: prompt ?? this.prompt,
      actionType: actionType ?? this.actionType,
      targetYear: targetYear is int? ? targetYear : this.targetYear,
    );
  }
}
