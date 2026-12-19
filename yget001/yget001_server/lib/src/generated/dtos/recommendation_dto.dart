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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:yget001_server/src/generated/protocol.dart' as _iui75u8d;
import '../dtos/place_summary_dto.dart' as _iozs4eoj;

abstract class RecommendationDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RecommendationDto._({
    required this.placeSummary,
    required this.reason,
  });

  factory RecommendationDto({
    required _iozs4eoj.PlaceSummaryDto placeSummary,
    required String reason,
  }) = _RecommendationDtoImpl;

  factory RecommendationDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecommendationDto(
      placeSummary: _iui75u8d.Protocol().deserialize<_iozs4eoj.PlaceSummaryDto>(
        jsonSerialization['placeSummary'],
      ),
      reason: jsonSerialization['reason'] as String,
    );
  }

  _iozs4eoj.PlaceSummaryDto placeSummary;

  String reason;

  /// Returns a shallow copy of this [RecommendationDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecommendationDto copyWith({
    _iozs4eoj.PlaceSummaryDto? placeSummary,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecommendationDto',
      'placeSummary': placeSummary.toJson(),
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecommendationDto',
      'placeSummary': placeSummary.toJsonForProtocol(),
      'reason': reason,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RecommendationDtoImpl extends RecommendationDto {
  _RecommendationDtoImpl({
    required _iozs4eoj.PlaceSummaryDto placeSummary,
    required String reason,
  }) : super._(
         placeSummary: placeSummary,
         reason: reason,
       );

  /// Returns a shallow copy of this [RecommendationDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecommendationDto copyWith({
    _iozs4eoj.PlaceSummaryDto? placeSummary,
    String? reason,
  }) {
    return RecommendationDto(
      placeSummary: placeSummary ?? this.placeSummary.copyWith(),
      reason: reason ?? this.reason,
    );
  }
}
