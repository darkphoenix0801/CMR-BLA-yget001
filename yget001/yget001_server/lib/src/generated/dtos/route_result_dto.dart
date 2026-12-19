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
import '../dtos/route_step_dto.dart' as _ihflhhod;

abstract class RouteResultDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RouteResultDto._({
    required this.mode,
    required this.isFallbackStraightLine,
    required this.distanceMeters,
    required this.durationSeconds,
    required this.polylineLat,
    required this.polylineLng,
    required this.steps,
    required this.sourceNotice,
    required this.fetchedAt,
  });

  factory RouteResultDto({
    required String mode,
    required bool isFallbackStraightLine,
    required double distanceMeters,
    required double durationSeconds,
    required List<double> polylineLat,
    required List<double> polylineLng,
    required List<_ihflhhod.RouteStepDto> steps,
    required String sourceNotice,
    required DateTime fetchedAt,
  }) = _RouteResultDtoImpl;

  factory RouteResultDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteResultDto(
      mode: jsonSerialization['mode'] as String,
      isFallbackStraightLine: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isFallbackStraightLine'],
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
      durationSeconds: (jsonSerialization['durationSeconds'] as num).toDouble(),
      polylineLat: _iui75u8d.Protocol().deserialize<List<double>>(
        jsonSerialization['polylineLat'],
      ),
      polylineLng: _iui75u8d.Protocol().deserialize<List<double>>(
        jsonSerialization['polylineLng'],
      ),
      steps: _iui75u8d.Protocol().deserialize<List<_ihflhhod.RouteStepDto>>(
        jsonSerialization['steps'],
      ),
      sourceNotice: jsonSerialization['sourceNotice'] as String,
      fetchedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['fetchedAt'],
      ),
    );
  }

  String mode;

  bool isFallbackStraightLine;

  double distanceMeters;

  double durationSeconds;

  List<double> polylineLat;

  List<double> polylineLng;

  List<_ihflhhod.RouteStepDto> steps;

  String sourceNotice;

  DateTime fetchedAt;

  /// Returns a shallow copy of this [RouteResultDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RouteResultDto copyWith({
    String? mode,
    bool? isFallbackStraightLine,
    double? distanceMeters,
    double? durationSeconds,
    List<double>? polylineLat,
    List<double>? polylineLng,
    List<_ihflhhod.RouteStepDto>? steps,
    String? sourceNotice,
    DateTime? fetchedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteResultDto',
      'mode': mode,
      'isFallbackStraightLine': isFallbackStraightLine,
      'distanceMeters': distanceMeters,
      'durationSeconds': durationSeconds,
      'polylineLat': polylineLat.toJson(),
      'polylineLng': polylineLng.toJson(),
      'steps': steps.toJson(valueToJson: (v) => v.toJson()),
      'sourceNotice': sourceNotice,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteResultDto',
      'mode': mode,
      'isFallbackStraightLine': isFallbackStraightLine,
      'distanceMeters': distanceMeters,
      'durationSeconds': durationSeconds,
      'polylineLat': polylineLat.toJson(),
      'polylineLng': polylineLng.toJson(),
      'steps': steps.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'sourceNotice': sourceNotice,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RouteResultDtoImpl extends RouteResultDto {
  _RouteResultDtoImpl({
    required String mode,
    required bool isFallbackStraightLine,
    required double distanceMeters,
    required double durationSeconds,
    required List<double> polylineLat,
    required List<double> polylineLng,
    required List<_ihflhhod.RouteStepDto> steps,
    required String sourceNotice,
    required DateTime fetchedAt,
  }) : super._(
         mode: mode,
         isFallbackStraightLine: isFallbackStraightLine,
         distanceMeters: distanceMeters,
         durationSeconds: durationSeconds,
         polylineLat: polylineLat,
         polylineLng: polylineLng,
         steps: steps,
         sourceNotice: sourceNotice,
         fetchedAt: fetchedAt,
       );

  /// Returns a shallow copy of this [RouteResultDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RouteResultDto copyWith({
    String? mode,
    bool? isFallbackStraightLine,
    double? distanceMeters,
    double? durationSeconds,
    List<double>? polylineLat,
    List<double>? polylineLng,
    List<_ihflhhod.RouteStepDto>? steps,
    String? sourceNotice,
    DateTime? fetchedAt,
  }) {
    return RouteResultDto(
      mode: mode ?? this.mode,
      isFallbackStraightLine:
          isFallbackStraightLine ?? this.isFallbackStraightLine,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      polylineLat: polylineLat ?? this.polylineLat.map((e0) => e0).toList(),
      polylineLng: polylineLng ?? this.polylineLng.map((e0) => e0).toList(),
      steps: steps ?? this.steps.map((e0) => e0.copyWith()).toList(),
      sourceNotice: sourceNotice ?? this.sourceNotice,
      fetchedAt: fetchedAt ?? this.fetchedAt,
    );
  }
}
