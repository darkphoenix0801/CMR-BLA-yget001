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
import '../dtos/journey_stop_detail_dto.dart' as _iieuavkd;
import '../tables/journey.dart' as _iqeljvkh;
import '../tables/user_progress.dart' as _i20567sw;

abstract class JourneyDetailDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  JourneyDetailDto._({
    required this.journey,
    required this.stops,
    this.progress,
  });

  factory JourneyDetailDto({
    required _iqeljvkh.Journey journey,
    required List<_iieuavkd.JourneyStopDetailDto> stops,
    _i20567sw.UserProgress? progress,
  }) = _JourneyDetailDtoImpl;

  factory JourneyDetailDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return JourneyDetailDto(
      journey: _iui75u8d.Protocol().deserialize<_iqeljvkh.Journey>(
        jsonSerialization['journey'],
      ),
      stops: _iui75u8d.Protocol()
          .deserialize<List<_iieuavkd.JourneyStopDetailDto>>(
            jsonSerialization['stops'],
          ),
      progress: jsonSerialization['progress'] == null
          ? null
          : _iui75u8d.Protocol().deserialize<_i20567sw.UserProgress>(
              jsonSerialization['progress'],
            ),
    );
  }

  _iqeljvkh.Journey journey;

  List<_iieuavkd.JourneyStopDetailDto> stops;

  _i20567sw.UserProgress? progress;

  /// Returns a shallow copy of this [JourneyDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  JourneyDetailDto copyWith({
    _iqeljvkh.Journey? journey,
    List<_iieuavkd.JourneyStopDetailDto>? stops,
    _i20567sw.UserProgress? progress =
        const _UndefinedJourneyDetailDto$progress(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JourneyDetailDto',
      'journey': journey.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      if (progress != null) 'progress': progress?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JourneyDetailDto',
      'journey': journey.toJsonForProtocol(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (progress != null) 'progress': progress?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedJourneyDetailDto$progress extends _is.UndefinedSentinel
    implements _i20567sw.UserProgress {
  const _UndefinedJourneyDetailDto$progress();
}

class _JourneyDetailDtoImpl extends JourneyDetailDto {
  _JourneyDetailDtoImpl({
    required _iqeljvkh.Journey journey,
    required List<_iieuavkd.JourneyStopDetailDto> stops,
    _i20567sw.UserProgress? progress,
  }) : super._(
         journey: journey,
         stops: stops,
         progress: progress,
       );

  /// Returns a shallow copy of this [JourneyDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  JourneyDetailDto copyWith({
    _iqeljvkh.Journey? journey,
    List<_iieuavkd.JourneyStopDetailDto>? stops,
    _i20567sw.UserProgress? progress =
        const _UndefinedJourneyDetailDto$progress(),
  }) {
    return JourneyDetailDto(
      journey: journey ?? this.journey.copyWith(),
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
      progress: progress is _is.UndefinedSentinel
          ? this.progress?.copyWith()
          : progress,
    );
  }
}
