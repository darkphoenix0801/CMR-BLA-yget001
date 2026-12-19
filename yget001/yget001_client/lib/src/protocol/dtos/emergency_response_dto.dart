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
import '../dtos/emergency_service_dto.dart' as _iqrjmcq6;

abstract class EmergencyResponseDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EmergencyResponseDto._({
    required this.services,
    required this.attribution,
    required this.lastUpdated,
    required this.isCached,
    required this.disclaimer,
    this.errorMessage,
  });

  factory EmergencyResponseDto({
    required List<_iqrjmcq6.EmergencyServiceDto> services,
    required String attribution,
    required DateTime lastUpdated,
    required bool isCached,
    required String disclaimer,
    String? errorMessage,
  }) = _EmergencyResponseDtoImpl;

  factory EmergencyResponseDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return EmergencyResponseDto(
      services: _iio4b46s.Protocol()
          .deserialize<List<_iqrjmcq6.EmergencyServiceDto>>(
            jsonSerialization['services'],
          ),
      attribution: jsonSerialization['attribution'] as String,
      lastUpdated: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastUpdated'],
      ),
      isCached: _isc.BoolJsonExtension.fromJson(jsonSerialization['isCached']),
      disclaimer: jsonSerialization['disclaimer'] as String,
      errorMessage: jsonSerialization['errorMessage'] as String?,
    );
  }

  List<_iqrjmcq6.EmergencyServiceDto> services;

  String attribution;

  DateTime lastUpdated;

  bool isCached;

  String disclaimer;

  String? errorMessage;

  /// Returns a shallow copy of this [EmergencyResponseDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EmergencyResponseDto copyWith({
    List<_iqrjmcq6.EmergencyServiceDto>? services,
    String? attribution,
    DateTime? lastUpdated,
    bool? isCached,
    String? disclaimer,
    String? errorMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EmergencyResponseDto',
      'services': services.toJson(valueToJson: (v) => v.toJson()),
      'attribution': attribution,
      'lastUpdated': lastUpdated.toJson(),
      'isCached': isCached,
      'disclaimer': disclaimer,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EmergencyResponseDto',
      'services': services.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'attribution': attribution,
      'lastUpdated': lastUpdated.toJson(),
      'isCached': isCached,
      'disclaimer': disclaimer,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EmergencyResponseDtoImpl extends EmergencyResponseDto {
  _EmergencyResponseDtoImpl({
    required List<_iqrjmcq6.EmergencyServiceDto> services,
    required String attribution,
    required DateTime lastUpdated,
    required bool isCached,
    required String disclaimer,
    String? errorMessage,
  }) : super._(
         services: services,
         attribution: attribution,
         lastUpdated: lastUpdated,
         isCached: isCached,
         disclaimer: disclaimer,
         errorMessage: errorMessage,
       );

  /// Returns a shallow copy of this [EmergencyResponseDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EmergencyResponseDto copyWith({
    List<_iqrjmcq6.EmergencyServiceDto>? services,
    String? attribution,
    DateTime? lastUpdated,
    bool? isCached,
    String? disclaimer,
    Object? errorMessage = _Undefined,
  }) {
    return EmergencyResponseDto(
      services: services ?? this.services.map((e0) => e0.copyWith()).toList(),
      attribution: attribution ?? this.attribution,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      isCached: isCached ?? this.isCached,
      disclaimer: disclaimer ?? this.disclaimer,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
    );
  }
}
