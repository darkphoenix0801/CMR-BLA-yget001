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
import '../dtos/place_summary_dto.dart' as _iozs4eoj;
import '../tables/journey_stop.dart' as _i5uxa2p1;

abstract class JourneyStopDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JourneyStopDetailDto._({
    required this.stop,
    required this.placeSummary,
    required this.isCompleted,
    this.distanceFromPreviousMeters,
  });

  factory JourneyStopDetailDto({
    required _i5uxa2p1.JourneyStop stop,
    required _iozs4eoj.PlaceSummaryDto placeSummary,
    required bool isCompleted,
    double? distanceFromPreviousMeters,
  }) = _JourneyStopDetailDtoImpl;

  factory JourneyStopDetailDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return JourneyStopDetailDto(
      stop: _iio4b46s.Protocol().deserialize<_i5uxa2p1.JourneyStop>(
        jsonSerialization['stop'],
      ),
      placeSummary: _iio4b46s.Protocol().deserialize<_iozs4eoj.PlaceSummaryDto>(
        jsonSerialization['placeSummary'],
      ),
      isCompleted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCompleted'],
      ),
      distanceFromPreviousMeters:
          (jsonSerialization['distanceFromPreviousMeters'] as num?)?.toDouble(),
    );
  }

  _i5uxa2p1.JourneyStop stop;

  _iozs4eoj.PlaceSummaryDto placeSummary;

  bool isCompleted;

  double? distanceFromPreviousMeters;

  /// Returns a shallow copy of this [JourneyStopDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JourneyStopDetailDto copyWith({
    _i5uxa2p1.JourneyStop? stop,
    _iozs4eoj.PlaceSummaryDto? placeSummary,
    bool? isCompleted,
    double? distanceFromPreviousMeters,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JourneyStopDetailDto',
      'stop': stop.toJson(),
      'placeSummary': placeSummary.toJson(),
      'isCompleted': isCompleted,
      if (distanceFromPreviousMeters != null)
        'distanceFromPreviousMeters': distanceFromPreviousMeters,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JourneyStopDetailDto',
      'stop': stop.toJsonForProtocol(),
      'placeSummary': placeSummary.toJsonForProtocol(),
      'isCompleted': isCompleted,
      if (distanceFromPreviousMeters != null)
        'distanceFromPreviousMeters': distanceFromPreviousMeters,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JourneyStopDetailDtoImpl extends JourneyStopDetailDto {
  _JourneyStopDetailDtoImpl({
    required _i5uxa2p1.JourneyStop stop,
    required _iozs4eoj.PlaceSummaryDto placeSummary,
    required bool isCompleted,
    double? distanceFromPreviousMeters,
  }) : super._(
         stop: stop,
         placeSummary: placeSummary,
         isCompleted: isCompleted,
         distanceFromPreviousMeters: distanceFromPreviousMeters,
       );

  /// Returns a shallow copy of this [JourneyStopDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JourneyStopDetailDto copyWith({
    _i5uxa2p1.JourneyStop? stop,
    _iozs4eoj.PlaceSummaryDto? placeSummary,
    bool? isCompleted,
    Object? distanceFromPreviousMeters = _Undefined,
  }) {
    return JourneyStopDetailDto(
      stop: stop ?? this.stop.copyWith(),
      placeSummary: placeSummary ?? this.placeSummary.copyWith(),
      isCompleted: isCompleted ?? this.isCompleted,
      distanceFromPreviousMeters: distanceFromPreviousMeters is double?
          ? distanceFromPreviousMeters
          : this.distanceFromPreviousMeters,
    );
  }
}
