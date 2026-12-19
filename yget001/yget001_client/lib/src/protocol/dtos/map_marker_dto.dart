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
import '../enums/condition_status.dart' as _ikfvgfe9;

abstract class MapMarkerDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MapMarkerDto._({
    required this.id,
    this.entityId,
    required this.layer,
    required this.title,
    required this.subtitle,
    required this.latitude,
    required this.longitude,
    this.conditionStatus,
    this.slug,
    required this.sourceLabel,
    required this.isVerified,
  });

  factory MapMarkerDto({
    required String id,
    int? entityId,
    required String layer,
    required String title,
    required String subtitle,
    required double latitude,
    required double longitude,
    _ikfvgfe9.ConditionStatus? conditionStatus,
    String? slug,
    required String sourceLabel,
    required bool isVerified,
  }) = _MapMarkerDtoImpl;

  factory MapMarkerDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return MapMarkerDto(
      id: jsonSerialization['id'] as String,
      entityId: jsonSerialization['entityId'] as int?,
      layer: jsonSerialization['layer'] as String,
      title: jsonSerialization['title'] as String,
      subtitle: jsonSerialization['subtitle'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      conditionStatus: jsonSerialization['conditionStatus'] == null
          ? null
          : _ikfvgfe9.ConditionStatus.fromJson(
              (jsonSerialization['conditionStatus'] as String),
            ),
      slug: jsonSerialization['slug'] as String?,
      sourceLabel: jsonSerialization['sourceLabel'] as String,
      isVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isVerified'],
      ),
    );
  }

  String id;

  int? entityId;

  String layer;

  String title;

  String subtitle;

  double latitude;

  double longitude;

  _ikfvgfe9.ConditionStatus? conditionStatus;

  String? slug;

  String sourceLabel;

  bool isVerified;

  /// Returns a shallow copy of this [MapMarkerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MapMarkerDto copyWith({
    String? id,
    int? entityId,
    String? layer,
    String? title,
    String? subtitle,
    double? latitude,
    double? longitude,
    _ikfvgfe9.ConditionStatus? conditionStatus,
    String? slug,
    String? sourceLabel,
    bool? isVerified,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MapMarkerDto',
      'id': id,
      if (entityId != null) 'entityId': entityId,
      'layer': layer,
      'title': title,
      'subtitle': subtitle,
      'latitude': latitude,
      'longitude': longitude,
      if (conditionStatus != null) 'conditionStatus': conditionStatus?.toJson(),
      if (slug != null) 'slug': slug,
      'sourceLabel': sourceLabel,
      'isVerified': isVerified,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MapMarkerDto',
      'id': id,
      if (entityId != null) 'entityId': entityId,
      'layer': layer,
      'title': title,
      'subtitle': subtitle,
      'latitude': latitude,
      'longitude': longitude,
      if (conditionStatus != null) 'conditionStatus': conditionStatus?.toJson(),
      if (slug != null) 'slug': slug,
      'sourceLabel': sourceLabel,
      'isVerified': isVerified,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MapMarkerDtoImpl extends MapMarkerDto {
  _MapMarkerDtoImpl({
    required String id,
    int? entityId,
    required String layer,
    required String title,
    required String subtitle,
    required double latitude,
    required double longitude,
    _ikfvgfe9.ConditionStatus? conditionStatus,
    String? slug,
    required String sourceLabel,
    required bool isVerified,
  }) : super._(
         id: id,
         entityId: entityId,
         layer: layer,
         title: title,
         subtitle: subtitle,
         latitude: latitude,
         longitude: longitude,
         conditionStatus: conditionStatus,
         slug: slug,
         sourceLabel: sourceLabel,
         isVerified: isVerified,
       );

  /// Returns a shallow copy of this [MapMarkerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MapMarkerDto copyWith({
    String? id,
    Object? entityId = _Undefined,
    String? layer,
    String? title,
    String? subtitle,
    double? latitude,
    double? longitude,
    Object? conditionStatus = _Undefined,
    Object? slug = _Undefined,
    String? sourceLabel,
    bool? isVerified,
  }) {
    return MapMarkerDto(
      id: id ?? this.id,
      entityId: entityId is int? ? entityId : this.entityId,
      layer: layer ?? this.layer,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      conditionStatus: conditionStatus is _ikfvgfe9.ConditionStatus?
          ? conditionStatus
          : this.conditionStatus,
      slug: slug is String? ? slug : this.slug,
      sourceLabel: sourceLabel ?? this.sourceLabel,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}
