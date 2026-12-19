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
import '../enums/moderation_status.dart' as _i1ajlhse;
import '../enums/place_pin_source_type.dart' as _iyc1f9s1;

abstract class PlacePin
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlacePin._({
    this.id,
    required this.creatorUserId,
    required this.name,
    required this.category,
    required this.description,
    this.approximateEra,
    this.accessNotes,
    this.photoUrl,
    required this.latitude,
    required this.longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    this.osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) : sourceType = sourceType ?? _iyc1f9s1.PlacePinSourceType.community,
       moderationStatus =
           moderationStatus ?? _i1ajlhse.ModerationStatus.pending,
       reportCount = reportCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory PlacePin({
    int? id,
    required String creatorUserId,
    required String name,
    required String category,
    required String description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    required double latitude,
    required double longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    String? osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) = _PlacePinImpl;

  factory PlacePin.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlacePin(
      id: jsonSerialization['id'] as int?,
      creatorUserId: jsonSerialization['creatorUserId'] as String,
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String,
      description: jsonSerialization['description'] as String,
      approximateEra: jsonSerialization['approximateEra'] as String?,
      accessNotes: jsonSerialization['accessNotes'] as String?,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      sourceType: jsonSerialization['sourceType'] == null
          ? null
          : _iyc1f9s1.PlacePinSourceType.fromJson(
              (jsonSerialization['sourceType'] as String),
            ),
      osmId: jsonSerialization['osmId'] as String?,
      moderationStatus: jsonSerialization['moderationStatus'] == null
          ? null
          : _i1ajlhse.ModerationStatus.fromJson(
              (jsonSerialization['moderationStatus'] as String),
            ),
      reportCount: jsonSerialization['reportCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String creatorUserId;

  String name;

  String category;

  String description;

  String? approximateEra;

  String? accessNotes;

  String? photoUrl;

  double latitude;

  double longitude;

  _iyc1f9s1.PlacePinSourceType sourceType;

  String? osmId;

  _i1ajlhse.ModerationStatus moderationStatus;

  int reportCount;

  DateTime createdAt;

  /// Returns a shallow copy of this [PlacePin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlacePin copyWith({
    int? id,
    String? creatorUserId,
    String? name,
    String? category,
    String? description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    String? osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlacePin',
      if (id != null) 'id': id,
      'creatorUserId': creatorUserId,
      'name': name,
      'category': category,
      'description': description,
      if (approximateEra != null) 'approximateEra': approximateEra,
      if (accessNotes != null) 'accessNotes': accessNotes,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'latitude': latitude,
      'longitude': longitude,
      'sourceType': sourceType.toJson(),
      if (osmId != null) 'osmId': osmId,
      'moderationStatus': moderationStatus.toJson(),
      'reportCount': reportCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlacePin',
      if (id != null) 'id': id,
      'creatorUserId': creatorUserId,
      'name': name,
      'category': category,
      'description': description,
      if (approximateEra != null) 'approximateEra': approximateEra,
      if (accessNotes != null) 'accessNotes': accessNotes,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'latitude': latitude,
      'longitude': longitude,
      'sourceType': sourceType.toJson(),
      if (osmId != null) 'osmId': osmId,
      'moderationStatus': moderationStatus.toJson(),
      'reportCount': reportCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlacePinImpl extends PlacePin {
  _PlacePinImpl({
    int? id,
    required String creatorUserId,
    required String name,
    required String category,
    required String description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    required double latitude,
    required double longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    String? osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) : super._(
         id: id,
         creatorUserId: creatorUserId,
         name: name,
         category: category,
         description: description,
         approximateEra: approximateEra,
         accessNotes: accessNotes,
         photoUrl: photoUrl,
         latitude: latitude,
         longitude: longitude,
         sourceType: sourceType,
         osmId: osmId,
         moderationStatus: moderationStatus,
         reportCount: reportCount,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PlacePin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlacePin copyWith({
    Object? id = _Undefined,
    String? creatorUserId,
    String? name,
    String? category,
    String? description,
    Object? approximateEra = _Undefined,
    Object? accessNotes = _Undefined,
    Object? photoUrl = _Undefined,
    double? latitude,
    double? longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    Object? osmId = _Undefined,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) {
    return PlacePin(
      id: id is int? ? id : this.id,
      creatorUserId: creatorUserId ?? this.creatorUserId,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      approximateEra: approximateEra is String?
          ? approximateEra
          : this.approximateEra,
      accessNotes: accessNotes is String? ? accessNotes : this.accessNotes,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      sourceType: sourceType ?? this.sourceType,
      osmId: osmId is String? ? osmId : this.osmId,
      moderationStatus: moderationStatus ?? this.moderationStatus,
      reportCount: reportCount ?? this.reportCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
