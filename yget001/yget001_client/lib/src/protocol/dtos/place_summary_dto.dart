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
import '../enums/condition_status.dart' as _ikfvgfe9;
import '../tables/place.dart' as _i1bb1x6v;

abstract class PlaceSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceSummaryDto._({
    required this.place,
    this.distanceMeters,
    required this.conditionStatus,
    required this.assetCount,
    required this.storyCount,
    required this.memoryCount,
    required this.hiddenDetailCount,
    this.earliestYearLabel,
    this.latestYearLabel,
  });

  factory PlaceSummaryDto({
    required _i1bb1x6v.Place place,
    double? distanceMeters,
    required _ikfvgfe9.ConditionStatus conditionStatus,
    required int assetCount,
    required int storyCount,
    required int memoryCount,
    required int hiddenDetailCount,
    String? earliestYearLabel,
    String? latestYearLabel,
  }) = _PlaceSummaryDtoImpl;

  factory PlaceSummaryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceSummaryDto(
      place: _iio4b46s.Protocol().deserialize<_i1bb1x6v.Place>(
        jsonSerialization['place'],
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num?)?.toDouble(),
      conditionStatus: _ikfvgfe9.ConditionStatus.fromJson(
        (jsonSerialization['conditionStatus'] as String),
      ),
      assetCount: jsonSerialization['assetCount'] as int,
      storyCount: jsonSerialization['storyCount'] as int,
      memoryCount: jsonSerialization['memoryCount'] as int,
      hiddenDetailCount: jsonSerialization['hiddenDetailCount'] as int,
      earliestYearLabel: jsonSerialization['earliestYearLabel'] as String?,
      latestYearLabel: jsonSerialization['latestYearLabel'] as String?,
    );
  }

  _i1bb1x6v.Place place;

  double? distanceMeters;

  _ikfvgfe9.ConditionStatus conditionStatus;

  int assetCount;

  int storyCount;

  int memoryCount;

  int hiddenDetailCount;

  String? earliestYearLabel;

  String? latestYearLabel;

  /// Returns a shallow copy of this [PlaceSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceSummaryDto copyWith({
    _i1bb1x6v.Place? place,
    double? distanceMeters,
    _ikfvgfe9.ConditionStatus? conditionStatus,
    int? assetCount,
    int? storyCount,
    int? memoryCount,
    int? hiddenDetailCount,
    String? earliestYearLabel,
    String? latestYearLabel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceSummaryDto',
      'place': place.toJson(),
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'conditionStatus': conditionStatus.toJson(),
      'assetCount': assetCount,
      'storyCount': storyCount,
      'memoryCount': memoryCount,
      'hiddenDetailCount': hiddenDetailCount,
      if (earliestYearLabel != null) 'earliestYearLabel': earliestYearLabel,
      if (latestYearLabel != null) 'latestYearLabel': latestYearLabel,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceSummaryDto',
      'place': place.toJsonForProtocol(),
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'conditionStatus': conditionStatus.toJson(),
      'assetCount': assetCount,
      'storyCount': storyCount,
      'memoryCount': memoryCount,
      'hiddenDetailCount': hiddenDetailCount,
      if (earliestYearLabel != null) 'earliestYearLabel': earliestYearLabel,
      if (latestYearLabel != null) 'latestYearLabel': latestYearLabel,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaceSummaryDtoImpl extends PlaceSummaryDto {
  _PlaceSummaryDtoImpl({
    required _i1bb1x6v.Place place,
    double? distanceMeters,
    required _ikfvgfe9.ConditionStatus conditionStatus,
    required int assetCount,
    required int storyCount,
    required int memoryCount,
    required int hiddenDetailCount,
    String? earliestYearLabel,
    String? latestYearLabel,
  }) : super._(
         place: place,
         distanceMeters: distanceMeters,
         conditionStatus: conditionStatus,
         assetCount: assetCount,
         storyCount: storyCount,
         memoryCount: memoryCount,
         hiddenDetailCount: hiddenDetailCount,
         earliestYearLabel: earliestYearLabel,
         latestYearLabel: latestYearLabel,
       );

  /// Returns a shallow copy of this [PlaceSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceSummaryDto copyWith({
    _i1bb1x6v.Place? place,
    Object? distanceMeters = _Undefined,
    _ikfvgfe9.ConditionStatus? conditionStatus,
    int? assetCount,
    int? storyCount,
    int? memoryCount,
    int? hiddenDetailCount,
    Object? earliestYearLabel = _Undefined,
    Object? latestYearLabel = _Undefined,
  }) {
    return PlaceSummaryDto(
      place: place ?? this.place.copyWith(),
      distanceMeters: distanceMeters is double?
          ? distanceMeters
          : this.distanceMeters,
      conditionStatus: conditionStatus ?? this.conditionStatus,
      assetCount: assetCount ?? this.assetCount,
      storyCount: storyCount ?? this.storyCount,
      memoryCount: memoryCount ?? this.memoryCount,
      hiddenDetailCount: hiddenDetailCount ?? this.hiddenDetailCount,
      earliestYearLabel: earliestYearLabel is String?
          ? earliestYearLabel
          : this.earliestYearLabel,
      latestYearLabel: latestYearLabel is String?
          ? latestYearLabel
          : this.latestYearLabel,
    );
  }
}
