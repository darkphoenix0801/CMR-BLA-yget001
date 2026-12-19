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
import '../dtos/walk_plan_stop_dto.dart' as _i85pvtxs;

abstract class WalkPlanDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WalkPlanDto._({
    required this.title,
    required this.estimatedMinutes,
    required this.totalDistanceKm,
    required this.stops,
    this.savedJourneyId,
    required this.badgeLabel,
    required this.modelVersion,
  });

  factory WalkPlanDto({
    required String title,
    required int estimatedMinutes,
    required double totalDistanceKm,
    required List<_i85pvtxs.WalkPlanStopDto> stops,
    int? savedJourneyId,
    required String badgeLabel,
    required String modelVersion,
  }) = _WalkPlanDtoImpl;

  factory WalkPlanDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return WalkPlanDto(
      title: jsonSerialization['title'] as String,
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      totalDistanceKm: (jsonSerialization['totalDistanceKm'] as num).toDouble(),
      stops: _iio4b46s.Protocol().deserialize<List<_i85pvtxs.WalkPlanStopDto>>(
        jsonSerialization['stops'],
      ),
      savedJourneyId: jsonSerialization['savedJourneyId'] as int?,
      badgeLabel: jsonSerialization['badgeLabel'] as String,
      modelVersion: jsonSerialization['modelVersion'] as String,
    );
  }

  String title;

  int estimatedMinutes;

  double totalDistanceKm;

  List<_i85pvtxs.WalkPlanStopDto> stops;

  int? savedJourneyId;

  String badgeLabel;

  String modelVersion;

  /// Returns a shallow copy of this [WalkPlanDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WalkPlanDto copyWith({
    String? title,
    int? estimatedMinutes,
    double? totalDistanceKm,
    List<_i85pvtxs.WalkPlanStopDto>? stops,
    int? savedJourneyId,
    String? badgeLabel,
    String? modelVersion,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WalkPlanDto',
      'title': title,
      'estimatedMinutes': estimatedMinutes,
      'totalDistanceKm': totalDistanceKm,
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      if (savedJourneyId != null) 'savedJourneyId': savedJourneyId,
      'badgeLabel': badgeLabel,
      'modelVersion': modelVersion,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WalkPlanDto',
      'title': title,
      'estimatedMinutes': estimatedMinutes,
      'totalDistanceKm': totalDistanceKm,
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (savedJourneyId != null) 'savedJourneyId': savedJourneyId,
      'badgeLabel': badgeLabel,
      'modelVersion': modelVersion,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WalkPlanDtoImpl extends WalkPlanDto {
  _WalkPlanDtoImpl({
    required String title,
    required int estimatedMinutes,
    required double totalDistanceKm,
    required List<_i85pvtxs.WalkPlanStopDto> stops,
    int? savedJourneyId,
    required String badgeLabel,
    required String modelVersion,
  }) : super._(
         title: title,
         estimatedMinutes: estimatedMinutes,
         totalDistanceKm: totalDistanceKm,
         stops: stops,
         savedJourneyId: savedJourneyId,
         badgeLabel: badgeLabel,
         modelVersion: modelVersion,
       );

  /// Returns a shallow copy of this [WalkPlanDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WalkPlanDto copyWith({
    String? title,
    int? estimatedMinutes,
    double? totalDistanceKm,
    List<_i85pvtxs.WalkPlanStopDto>? stops,
    Object? savedJourneyId = _Undefined,
    String? badgeLabel,
    String? modelVersion,
  }) {
    return WalkPlanDto(
      title: title ?? this.title,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      totalDistanceKm: totalDistanceKm ?? this.totalDistanceKm,
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
      savedJourneyId: savedJourneyId is int?
          ? savedJourneyId
          : this.savedJourneyId,
      badgeLabel: badgeLabel ?? this.badgeLabel,
      modelVersion: modelVersion ?? this.modelVersion,
    );
  }
}
