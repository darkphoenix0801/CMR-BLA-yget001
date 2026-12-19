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

abstract class RouteStepDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RouteStepDto._({
    required this.instruction,
    required this.distanceMeters,
    required this.durationSeconds,
  });

  factory RouteStepDto({
    required String instruction,
    required double distanceMeters,
    required double durationSeconds,
  }) = _RouteStepDtoImpl;

  factory RouteStepDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteStepDto(
      instruction: jsonSerialization['instruction'] as String,
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
      durationSeconds: (jsonSerialization['durationSeconds'] as num).toDouble(),
    );
  }

  String instruction;

  double distanceMeters;

  double durationSeconds;

  /// Returns a shallow copy of this [RouteStepDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RouteStepDto copyWith({
    String? instruction,
    double? distanceMeters,
    double? durationSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteStepDto',
      'instruction': instruction,
      'distanceMeters': distanceMeters,
      'durationSeconds': durationSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteStepDto',
      'instruction': instruction,
      'distanceMeters': distanceMeters,
      'durationSeconds': durationSeconds,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RouteStepDtoImpl extends RouteStepDto {
  _RouteStepDtoImpl({
    required String instruction,
    required double distanceMeters,
    required double durationSeconds,
  }) : super._(
         instruction: instruction,
         distanceMeters: distanceMeters,
         durationSeconds: durationSeconds,
       );

  /// Returns a shallow copy of this [RouteStepDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RouteStepDto copyWith({
    String? instruction,
    double? distanceMeters,
    double? durationSeconds,
  }) {
    return RouteStepDto(
      instruction: instruction ?? this.instruction,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }
}
