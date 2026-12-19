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
import '../tables/memory.dart' as _i334meri;
import '../tables/place_pin.dart' as _i95jwx7l;

abstract class ModerationQueueDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationQueueDto._({
    required this.pendingMemories,
    required this.pendingPins,
  });

  factory ModerationQueueDto({
    required List<_i334meri.Memory> pendingMemories,
    required List<_i95jwx7l.PlacePin> pendingPins,
  }) = _ModerationQueueDtoImpl;

  factory ModerationQueueDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationQueueDto(
      pendingMemories: _iio4b46s.Protocol().deserialize<List<_i334meri.Memory>>(
        jsonSerialization['pendingMemories'],
      ),
      pendingPins: _iio4b46s.Protocol().deserialize<List<_i95jwx7l.PlacePin>>(
        jsonSerialization['pendingPins'],
      ),
    );
  }

  List<_i334meri.Memory> pendingMemories;

  List<_i95jwx7l.PlacePin> pendingPins;

  /// Returns a shallow copy of this [ModerationQueueDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationQueueDto copyWith({
    List<_i334meri.Memory>? pendingMemories,
    List<_i95jwx7l.PlacePin>? pendingPins,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationQueueDto',
      'pendingMemories': pendingMemories.toJson(valueToJson: (v) => v.toJson()),
      'pendingPins': pendingPins.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationQueueDto',
      'pendingMemories': pendingMemories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'pendingPins': pendingPins.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ModerationQueueDtoImpl extends ModerationQueueDto {
  _ModerationQueueDtoImpl({
    required List<_i334meri.Memory> pendingMemories,
    required List<_i95jwx7l.PlacePin> pendingPins,
  }) : super._(
         pendingMemories: pendingMemories,
         pendingPins: pendingPins,
       );

  /// Returns a shallow copy of this [ModerationQueueDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationQueueDto copyWith({
    List<_i334meri.Memory>? pendingMemories,
    List<_i95jwx7l.PlacePin>? pendingPins,
  }) {
    return ModerationQueueDto(
      pendingMemories:
          pendingMemories ??
          this.pendingMemories.map((e0) => e0.copyWith()).toList(),
      pendingPins:
          pendingPins ?? this.pendingPins.map((e0) => e0.copyWith()).toList(),
    );
  }
}
