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
import '../enums/attribution_preference.dart' as _itu273ju;
import '../enums/moderation_status.dart' as _i1ajlhse;
import '../enums/verification_label.dart' as _isjawvgs;

abstract class Memory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Memory._({
    this.id,
    required this.placeId,
    this.authorUserId,
    required this.title,
    required this.description,
    this.approximateYear,
    this.photoUrl,
    _itu273ju.AttributionPreference? attributionPreference,
    required this.displayAuthor,
    bool? isSampleData,
    _i1ajlhse.ModerationStatus? moderationStatus,
    _isjawvgs.VerificationLabel? verificationLabel,
    int? reportCount,
    DateTime? createdAt,
  }) : attributionPreference =
           attributionPreference ?? _itu273ju.AttributionPreference.publicName,
       isSampleData = isSampleData ?? false,
       moderationStatus =
           moderationStatus ?? _i1ajlhse.ModerationStatus.pending,
       verificationLabel =
           verificationLabel ?? _isjawvgs.VerificationLabel.communityMemory,
       reportCount = reportCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory Memory({
    int? id,
    required int placeId,
    String? authorUserId,
    required String title,
    required String description,
    String? approximateYear,
    String? photoUrl,
    _itu273ju.AttributionPreference? attributionPreference,
    required String displayAuthor,
    bool? isSampleData,
    _i1ajlhse.ModerationStatus? moderationStatus,
    _isjawvgs.VerificationLabel? verificationLabel,
    int? reportCount,
    DateTime? createdAt,
  }) = _MemoryImpl;

  factory Memory.fromJson(Map<String, dynamic> jsonSerialization) {
    return Memory(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      authorUserId: jsonSerialization['authorUserId'] as String?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      approximateYear: jsonSerialization['approximateYear'] as String?,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      attributionPreference: jsonSerialization['attributionPreference'] == null
          ? null
          : _itu273ju.AttributionPreference.fromJson(
              (jsonSerialization['attributionPreference'] as String),
            ),
      displayAuthor: jsonSerialization['displayAuthor'] as String,
      isSampleData: jsonSerialization['isSampleData'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSampleData']),
      moderationStatus: jsonSerialization['moderationStatus'] == null
          ? null
          : _i1ajlhse.ModerationStatus.fromJson(
              (jsonSerialization['moderationStatus'] as String),
            ),
      verificationLabel: jsonSerialization['verificationLabel'] == null
          ? null
          : _isjawvgs.VerificationLabel.fromJson(
              (jsonSerialization['verificationLabel'] as String),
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

  int placeId;

  String? authorUserId;

  String title;

  String description;

  String? approximateYear;

  String? photoUrl;

  _itu273ju.AttributionPreference attributionPreference;

  String displayAuthor;

  bool isSampleData;

  _i1ajlhse.ModerationStatus moderationStatus;

  _isjawvgs.VerificationLabel verificationLabel;

  int reportCount;

  DateTime createdAt;

  /// Returns a shallow copy of this [Memory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Memory copyWith({
    int? id,
    int? placeId,
    String? authorUserId,
    String? title,
    String? description,
    String? approximateYear,
    String? photoUrl,
    _itu273ju.AttributionPreference? attributionPreference,
    String? displayAuthor,
    bool? isSampleData,
    _i1ajlhse.ModerationStatus? moderationStatus,
    _isjawvgs.VerificationLabel? verificationLabel,
    int? reportCount,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Memory',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (authorUserId != null) 'authorUserId': authorUserId,
      'title': title,
      'description': description,
      if (approximateYear != null) 'approximateYear': approximateYear,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'attributionPreference': attributionPreference.toJson(),
      'displayAuthor': displayAuthor,
      'isSampleData': isSampleData,
      'moderationStatus': moderationStatus.toJson(),
      'verificationLabel': verificationLabel.toJson(),
      'reportCount': reportCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Memory',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (authorUserId != null) 'authorUserId': authorUserId,
      'title': title,
      'description': description,
      if (approximateYear != null) 'approximateYear': approximateYear,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'attributionPreference': attributionPreference.toJson(),
      'displayAuthor': displayAuthor,
      'isSampleData': isSampleData,
      'moderationStatus': moderationStatus.toJson(),
      'verificationLabel': verificationLabel.toJson(),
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

class _MemoryImpl extends Memory {
  _MemoryImpl({
    int? id,
    required int placeId,
    String? authorUserId,
    required String title,
    required String description,
    String? approximateYear,
    String? photoUrl,
    _itu273ju.AttributionPreference? attributionPreference,
    required String displayAuthor,
    bool? isSampleData,
    _i1ajlhse.ModerationStatus? moderationStatus,
    _isjawvgs.VerificationLabel? verificationLabel,
    int? reportCount,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         authorUserId: authorUserId,
         title: title,
         description: description,
         approximateYear: approximateYear,
         photoUrl: photoUrl,
         attributionPreference: attributionPreference,
         displayAuthor: displayAuthor,
         isSampleData: isSampleData,
         moderationStatus: moderationStatus,
         verificationLabel: verificationLabel,
         reportCount: reportCount,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Memory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Memory copyWith({
    Object? id = _Undefined,
    int? placeId,
    Object? authorUserId = _Undefined,
    String? title,
    String? description,
    Object? approximateYear = _Undefined,
    Object? photoUrl = _Undefined,
    _itu273ju.AttributionPreference? attributionPreference,
    String? displayAuthor,
    bool? isSampleData,
    _i1ajlhse.ModerationStatus? moderationStatus,
    _isjawvgs.VerificationLabel? verificationLabel,
    int? reportCount,
    DateTime? createdAt,
  }) {
    return Memory(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      authorUserId: authorUserId is String? ? authorUserId : this.authorUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      approximateYear: approximateYear is String?
          ? approximateYear
          : this.approximateYear,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      attributionPreference:
          attributionPreference ?? this.attributionPreference,
      displayAuthor: displayAuthor ?? this.displayAuthor,
      isSampleData: isSampleData ?? this.isSampleData,
      moderationStatus: moderationStatus ?? this.moderationStatus,
      verificationLabel: verificationLabel ?? this.verificationLabel,
      reportCount: reportCount ?? this.reportCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
