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

abstract class JourneyStop
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JourneyStop._({
    this.id,
    required this.journeyId,
    required this.placeId,
    required this.stopOrder,
    required this.introNote,
  });

  factory JourneyStop({
    int? id,
    required int journeyId,
    required int placeId,
    required int stopOrder,
    required String introNote,
  }) = _JourneyStopImpl;

  factory JourneyStop.fromJson(Map<String, dynamic> jsonSerialization) {
    return JourneyStop(
      id: jsonSerialization['id'] as int?,
      journeyId: jsonSerialization['journeyId'] as int,
      placeId: jsonSerialization['placeId'] as int,
      stopOrder: jsonSerialization['stopOrder'] as int,
      introNote: jsonSerialization['introNote'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int journeyId;

  int placeId;

  int stopOrder;

  String introNote;

  /// Returns a shallow copy of this [JourneyStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JourneyStop copyWith({
    int? id,
    int? journeyId,
    int? placeId,
    int? stopOrder,
    String? introNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JourneyStop',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'placeId': placeId,
      'stopOrder': stopOrder,
      'introNote': introNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JourneyStop',
      if (id != null) 'id': id,
      'journeyId': journeyId,
      'placeId': placeId,
      'stopOrder': stopOrder,
      'introNote': introNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JourneyStopImpl extends JourneyStop {
  _JourneyStopImpl({
    int? id,
    required int journeyId,
    required int placeId,
    required int stopOrder,
    required String introNote,
  }) : super._(
         id: id,
         journeyId: journeyId,
         placeId: placeId,
         stopOrder: stopOrder,
         introNote: introNote,
       );

  /// Returns a shallow copy of this [JourneyStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JourneyStop copyWith({
    Object? id = _Undefined,
    int? journeyId,
    int? placeId,
    int? stopOrder,
    String? introNote,
  }) {
    return JourneyStop(
      id: id is int? ? id : this.id,
      journeyId: journeyId ?? this.journeyId,
      placeId: placeId ?? this.placeId,
      stopOrder: stopOrder ?? this.stopOrder,
      introNote: introNote ?? this.introNote,
    );
  }
}
