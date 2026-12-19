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
import '../enums/damage_category.dart' as _immgi2hj;
import '../enums/damage_report_status.dart' as _i24eaclj;

abstract class DamageReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DamageReport._({
    this.id,
    required this.placeId,
    required this.reporterUserId,
    required this.category,
    required this.description,
    this.photoUrl,
    this.latitude,
    this.longitude,
    _i24eaclj.DamageReportStatus? status,
    this.officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i24eaclj.DamageReportStatus.submitted,
       exifStrippedConfirmed = exifStrippedConfirmed ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DamageReport({
    int? id,
    required int placeId,
    required String reporterUserId,
    required _immgi2hj.DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _i24eaclj.DamageReportStatus? status,
    String? officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DamageReportImpl;

  factory DamageReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return DamageReport(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      reporterUserId: jsonSerialization['reporterUserId'] as String,
      category: _immgi2hj.DamageCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      description: jsonSerialization['description'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      status: jsonSerialization['status'] == null
          ? null
          : _i24eaclj.DamageReportStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      officialNote: jsonSerialization['officialNote'] as String?,
      exifStrippedConfirmed: jsonSerialization['exifStrippedConfirmed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['exifStrippedConfirmed'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  String reporterUserId;

  _immgi2hj.DamageCategory category;

  String description;

  String? photoUrl;

  double? latitude;

  double? longitude;

  _i24eaclj.DamageReportStatus status;

  String? officialNote;

  bool exifStrippedConfirmed;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DamageReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DamageReport copyWith({
    int? id,
    int? placeId,
    String? reporterUserId,
    _immgi2hj.DamageCategory? category,
    String? description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _i24eaclj.DamageReportStatus? status,
    String? officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DamageReport',
      if (id != null) 'id': id,
      'placeId': placeId,
      'reporterUserId': reporterUserId,
      'category': category.toJson(),
      'description': description,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'status': status.toJson(),
      if (officialNote != null) 'officialNote': officialNote,
      'exifStrippedConfirmed': exifStrippedConfirmed,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DamageReport',
      if (id != null) 'id': id,
      'placeId': placeId,
      'reporterUserId': reporterUserId,
      'category': category.toJson(),
      'description': description,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'status': status.toJson(),
      if (officialNote != null) 'officialNote': officialNote,
      'exifStrippedConfirmed': exifStrippedConfirmed,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DamageReportImpl extends DamageReport {
  _DamageReportImpl({
    int? id,
    required int placeId,
    required String reporterUserId,
    required _immgi2hj.DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _i24eaclj.DamageReportStatus? status,
    String? officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         placeId: placeId,
         reporterUserId: reporterUserId,
         category: category,
         description: description,
         photoUrl: photoUrl,
         latitude: latitude,
         longitude: longitude,
         status: status,
         officialNote: officialNote,
         exifStrippedConfirmed: exifStrippedConfirmed,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DamageReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DamageReport copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? reporterUserId,
    _immgi2hj.DamageCategory? category,
    String? description,
    Object? photoUrl = _Undefined,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    _i24eaclj.DamageReportStatus? status,
    Object? officialNote = _Undefined,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DamageReport(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      reporterUserId: reporterUserId ?? this.reporterUserId,
      category: category ?? this.category,
      description: description ?? this.description,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      status: status ?? this.status,
      officialNote: officialNote is String? ? officialNote : this.officialNote,
      exifStrippedConfirmed:
          exifStrippedConfirmed ?? this.exifStrippedConfirmed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
