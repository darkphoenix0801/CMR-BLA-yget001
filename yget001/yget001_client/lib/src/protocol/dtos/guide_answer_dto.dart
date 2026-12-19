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
import 'package:yget001_client/src/protocol/protocol.dart' as _iio4b46s;
import '../dtos/guide_citation_dto.dart' as _idpe70gd;

abstract class GuideAnswerDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuideAnswerDto._({
    required this.answer,
    required this.language,
    required this.isMachineTranslated,
    required this.usedFallbackSearch,
    required this.badgeLabel,
    required this.modelVersion,
    required this.citations,
    this.suggestedPeriodYear,
    required this.disclaimer,
  });

  factory GuideAnswerDto({
    required String answer,
    required String language,
    required bool isMachineTranslated,
    required bool usedFallbackSearch,
    required String badgeLabel,
    required String modelVersion,
    required List<_idpe70gd.GuideCitationDto> citations,
    int? suggestedPeriodYear,
    required String disclaimer,
  }) = _GuideAnswerDtoImpl;

  factory GuideAnswerDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuideAnswerDto(
      answer: jsonSerialization['answer'] as String,
      language: jsonSerialization['language'] as String,
      isMachineTranslated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isMachineTranslated'],
      ),
      usedFallbackSearch: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['usedFallbackSearch'],
      ),
      badgeLabel: jsonSerialization['badgeLabel'] as String,
      modelVersion: jsonSerialization['modelVersion'] as String,
      citations: _iio4b46s.Protocol()
          .deserialize<List<_idpe70gd.GuideCitationDto>>(
            jsonSerialization['citations'],
          ),
      suggestedPeriodYear: jsonSerialization['suggestedPeriodYear'] as int?,
      disclaimer: jsonSerialization['disclaimer'] as String,
    );
  }

  String answer;

  String language;

  bool isMachineTranslated;

  bool usedFallbackSearch;

  String badgeLabel;

  String modelVersion;

  List<_idpe70gd.GuideCitationDto> citations;

  int? suggestedPeriodYear;

  String disclaimer;

  /// Returns a shallow copy of this [GuideAnswerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuideAnswerDto copyWith({
    String? answer,
    String? language,
    bool? isMachineTranslated,
    bool? usedFallbackSearch,
    String? badgeLabel,
    String? modelVersion,
    List<_idpe70gd.GuideCitationDto>? citations,
    int? suggestedPeriodYear,
    String? disclaimer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuideAnswerDto',
      'answer': answer,
      'language': language,
      'isMachineTranslated': isMachineTranslated,
      'usedFallbackSearch': usedFallbackSearch,
      'badgeLabel': badgeLabel,
      'modelVersion': modelVersion,
      'citations': citations.toJson(valueToJson: (v) => v.toJson()),
      if (suggestedPeriodYear != null)
        'suggestedPeriodYear': suggestedPeriodYear,
      'disclaimer': disclaimer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuideAnswerDto',
      'answer': answer,
      'language': language,
      'isMachineTranslated': isMachineTranslated,
      'usedFallbackSearch': usedFallbackSearch,
      'badgeLabel': badgeLabel,
      'modelVersion': modelVersion,
      'citations': citations.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (suggestedPeriodYear != null)
        'suggestedPeriodYear': suggestedPeriodYear,
      'disclaimer': disclaimer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuideAnswerDtoImpl extends GuideAnswerDto {
  _GuideAnswerDtoImpl({
    required String answer,
    required String language,
    required bool isMachineTranslated,
    required bool usedFallbackSearch,
    required String badgeLabel,
    required String modelVersion,
    required List<_idpe70gd.GuideCitationDto> citations,
    int? suggestedPeriodYear,
    required String disclaimer,
  }) : super._(
         answer: answer,
         language: language,
         isMachineTranslated: isMachineTranslated,
         usedFallbackSearch: usedFallbackSearch,
         badgeLabel: badgeLabel,
         modelVersion: modelVersion,
         citations: citations,
         suggestedPeriodYear: suggestedPeriodYear,
         disclaimer: disclaimer,
       );

  /// Returns a shallow copy of this [GuideAnswerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuideAnswerDto copyWith({
    String? answer,
    String? language,
    bool? isMachineTranslated,
    bool? usedFallbackSearch,
    String? badgeLabel,
    String? modelVersion,
    List<_idpe70gd.GuideCitationDto>? citations,
    Object? suggestedPeriodYear = _Undefined,
    String? disclaimer,
  }) {
    return GuideAnswerDto(
      answer: answer ?? this.answer,
      language: language ?? this.language,
      isMachineTranslated: isMachineTranslated ?? this.isMachineTranslated,
      usedFallbackSearch: usedFallbackSearch ?? this.usedFallbackSearch,
      badgeLabel: badgeLabel ?? this.badgeLabel,
      modelVersion: modelVersion ?? this.modelVersion,
      citations:
          citations ?? this.citations.map((e0) => e0.copyWith()).toList(),
      suggestedPeriodYear: suggestedPeriodYear is int?
          ? suggestedPeriodYear
          : this.suggestedPeriodYear,
      disclaimer: disclaimer ?? this.disclaimer,
    );
  }
}
