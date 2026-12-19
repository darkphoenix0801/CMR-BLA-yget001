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
import '../tables/place.dart' as _i1bb1x6v;

abstract class WalkPlanStopDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WalkPlanStopDto._({
    required this.order,
    required this.place,
    required this.intro,
    required this.distanceFromPreviousKm,
  });

  factory WalkPlanStopDto({
    required int order,
    required _i1bb1x6v.Place place,
    required String intro,
    required double distanceFromPreviousKm,
  }) = _WalkPlanStopDtoImpl;

  factory WalkPlanStopDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return WalkPlanStopDto(
      order: jsonSerialization['order'] as int,
      place: _iio4b46s.Protocol().deserialize<_i1bb1x6v.Place>(
        jsonSerialization['place'],
      ),
      intro: jsonSerialization['intro'] as String,
      distanceFromPreviousKm:
          (jsonSerialization['distanceFromPreviousKm'] as num).toDouble(),
    );
  }

  int order;

  _i1bb1x6v.Place place;

  String intro;

  double distanceFromPreviousKm;

  /// Returns a shallow copy of this [WalkPlanStopDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WalkPlanStopDto copyWith({
    int? order,
    _i1bb1x6v.Place? place,
    String? intro,
    double? distanceFromPreviousKm,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WalkPlanStopDto',
      'order': order,
      'place': place.toJson(),
      'intro': intro,
      'distanceFromPreviousKm': distanceFromPreviousKm,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WalkPlanStopDto',
      'order': order,
      'place': place.toJsonForProtocol(),
      'intro': intro,
      'distanceFromPreviousKm': distanceFromPreviousKm,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WalkPlanStopDtoImpl extends WalkPlanStopDto {
  _WalkPlanStopDtoImpl({
    required int order,
    required _i1bb1x6v.Place place,
    required String intro,
    required double distanceFromPreviousKm,
  }) : super._(
         order: order,
         place: place,
         intro: intro,
         distanceFromPreviousKm: distanceFromPreviousKm,
       );

  /// Returns a shallow copy of this [WalkPlanStopDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WalkPlanStopDto copyWith({
    int? order,
    _i1bb1x6v.Place? place,
    String? intro,
    double? distanceFromPreviousKm,
  }) {
    return WalkPlanStopDto(
      order: order ?? this.order,
      place: place ?? this.place.copyWith(),
      intro: intro ?? this.intro,
      distanceFromPreviousKm:
          distanceFromPreviousKm ?? this.distanceFromPreviousKm,
    );
  }
}
