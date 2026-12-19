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

abstract class EmergencyServiceDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EmergencyServiceDto._({
    required this.osmId,
    required this.name,
    required this.amenityType,
    required this.latitude,
    required this.longitude,
    required this.distanceMeters,
    required this.estimatedMinutes,
    this.phone,
    this.address,
  });

  factory EmergencyServiceDto({
    required String osmId,
    required String name,
    required String amenityType,
    required double latitude,
    required double longitude,
    required double distanceMeters,
    required int estimatedMinutes,
    String? phone,
    String? address,
  }) = _EmergencyServiceDtoImpl;

  factory EmergencyServiceDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return EmergencyServiceDto(
      osmId: jsonSerialization['osmId'] as String,
      name: jsonSerialization['name'] as String,
      amenityType: jsonSerialization['amenityType'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      phone: jsonSerialization['phone'] as String?,
      address: jsonSerialization['address'] as String?,
    );
  }

  String osmId;

  String name;

  String amenityType;

  double latitude;

  double longitude;

  double distanceMeters;

  int estimatedMinutes;

  String? phone;

  String? address;

  /// Returns a shallow copy of this [EmergencyServiceDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EmergencyServiceDto copyWith({
    String? osmId,
    String? name,
    String? amenityType,
    double? latitude,
    double? longitude,
    double? distanceMeters,
    int? estimatedMinutes,
    String? phone,
    String? address,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EmergencyServiceDto',
      'osmId': osmId,
      'name': name,
      'amenityType': amenityType,
      'latitude': latitude,
      'longitude': longitude,
      'distanceMeters': distanceMeters,
      'estimatedMinutes': estimatedMinutes,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EmergencyServiceDto',
      'osmId': osmId,
      'name': name,
      'amenityType': amenityType,
      'latitude': latitude,
      'longitude': longitude,
      'distanceMeters': distanceMeters,
      'estimatedMinutes': estimatedMinutes,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EmergencyServiceDtoImpl extends EmergencyServiceDto {
  _EmergencyServiceDtoImpl({
    required String osmId,
    required String name,
    required String amenityType,
    required double latitude,
    required double longitude,
    required double distanceMeters,
    required int estimatedMinutes,
    String? phone,
    String? address,
  }) : super._(
         osmId: osmId,
         name: name,
         amenityType: amenityType,
         latitude: latitude,
         longitude: longitude,
         distanceMeters: distanceMeters,
         estimatedMinutes: estimatedMinutes,
         phone: phone,
         address: address,
       );

  /// Returns a shallow copy of this [EmergencyServiceDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EmergencyServiceDto copyWith({
    String? osmId,
    String? name,
    String? amenityType,
    double? latitude,
    double? longitude,
    double? distanceMeters,
    int? estimatedMinutes,
    Object? phone = _Undefined,
    Object? address = _Undefined,
  }) {
    return EmergencyServiceDto(
      osmId: osmId ?? this.osmId,
      name: name ?? this.name,
      amenityType: amenityType ?? this.amenityType,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      phone: phone is String? ? phone : this.phone,
      address: address is String? ? address : this.address,
    );
  }
}
