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
import '../enums/verification_label.dart' as _isjawvgs;

abstract class Place
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Place._({
    this.id,
    required this.slug,
    required this.name,
    required this.subtitle,
    required this.summary,
    required this.era,
    required this.yearBuiltLabel,
    required this.category,
    required this.areaName,
    required this.latitude,
    required this.longitude,
    int? discoveryRadiusMeters,
    required this.coverImageUrl,
    required this.coverThumbnailUrl,
    bool? isCompleteDemo,
    bool? isHiddenOrLesserKnown,
    this.openingInfo,
    this.accessibilityNotes,
    this.hazards,
    this.architecturalStyle,
    required this.sourceName,
    required this.sourceUrl,
    required this.verificationLabel,
    bool? isApproved,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : discoveryRadiusMeters = discoveryRadiusMeters ?? 150,
       isCompleteDemo = isCompleteDemo ?? false,
       isHiddenOrLesserKnown = isHiddenOrLesserKnown ?? false,
       isApproved = isApproved ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Place({
    int? id,
    required String slug,
    required String name,
    required String subtitle,
    required String summary,
    required String era,
    required String yearBuiltLabel,
    required String category,
    required String areaName,
    required double latitude,
    required double longitude,
    int? discoveryRadiusMeters,
    required String coverImageUrl,
    required String coverThumbnailUrl,
    bool? isCompleteDemo,
    bool? isHiddenOrLesserKnown,
    String? openingInfo,
    String? accessibilityNotes,
    String? hazards,
    String? architecturalStyle,
    required String sourceName,
    required String sourceUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
    bool? isApproved,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PlaceImpl;

  factory Place.fromJson(Map<String, dynamic> jsonSerialization) {
    return Place(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      subtitle: jsonSerialization['subtitle'] as String,
      summary: jsonSerialization['summary'] as String,
      era: jsonSerialization['era'] as String,
      yearBuiltLabel: jsonSerialization['yearBuiltLabel'] as String,
      category: jsonSerialization['category'] as String,
      areaName: jsonSerialization['areaName'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      discoveryRadiusMeters: jsonSerialization['discoveryRadiusMeters'] as int?,
      coverImageUrl: jsonSerialization['coverImageUrl'] as String,
      coverThumbnailUrl: jsonSerialization['coverThumbnailUrl'] as String,
      isCompleteDemo: jsonSerialization['isCompleteDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isCompleteDemo'],
            ),
      isHiddenOrLesserKnown: jsonSerialization['isHiddenOrLesserKnown'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isHiddenOrLesserKnown'],
            ),
      openingInfo: jsonSerialization['openingInfo'] as String?,
      accessibilityNotes: jsonSerialization['accessibilityNotes'] as String?,
      hazards: jsonSerialization['hazards'] as String?,
      architecturalStyle: jsonSerialization['architecturalStyle'] as String?,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
      isApproved: jsonSerialization['isApproved'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isApproved']),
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

  String slug;

  String name;

  String subtitle;

  String summary;

  String era;

  String yearBuiltLabel;

  String category;

  String areaName;

  double latitude;

  double longitude;

  int discoveryRadiusMeters;

  String coverImageUrl;

  String coverThumbnailUrl;

  bool isCompleteDemo;

  bool isHiddenOrLesserKnown;

  String? openingInfo;

  String? accessibilityNotes;

  String? hazards;

  String? architecturalStyle;

  String sourceName;

  String sourceUrl;

  _isjawvgs.VerificationLabel verificationLabel;

  bool isApproved;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Place copyWith({
    int? id,
    String? slug,
    String? name,
    String? subtitle,
    String? summary,
    String? era,
    String? yearBuiltLabel,
    String? category,
    String? areaName,
    double? latitude,
    double? longitude,
    int? discoveryRadiusMeters,
    String? coverImageUrl,
    String? coverThumbnailUrl,
    bool? isCompleteDemo,
    bool? isHiddenOrLesserKnown,
    String? openingInfo,
    String? accessibilityNotes,
    String? hazards,
    String? architecturalStyle,
    String? sourceName,
    String? sourceUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
    bool? isApproved,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Place',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'subtitle': subtitle,
      'summary': summary,
      'era': era,
      'yearBuiltLabel': yearBuiltLabel,
      'category': category,
      'areaName': areaName,
      'latitude': latitude,
      'longitude': longitude,
      'discoveryRadiusMeters': discoveryRadiusMeters,
      'coverImageUrl': coverImageUrl,
      'coverThumbnailUrl': coverThumbnailUrl,
      'isCompleteDemo': isCompleteDemo,
      'isHiddenOrLesserKnown': isHiddenOrLesserKnown,
      if (openingInfo != null) 'openingInfo': openingInfo,
      if (accessibilityNotes != null) 'accessibilityNotes': accessibilityNotes,
      if (hazards != null) 'hazards': hazards,
      if (architecturalStyle != null) 'architecturalStyle': architecturalStyle,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'verificationLabel': verificationLabel.toJson(),
      'isApproved': isApproved,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Place',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'subtitle': subtitle,
      'summary': summary,
      'era': era,
      'yearBuiltLabel': yearBuiltLabel,
      'category': category,
      'areaName': areaName,
      'latitude': latitude,
      'longitude': longitude,
      'discoveryRadiusMeters': discoveryRadiusMeters,
      'coverImageUrl': coverImageUrl,
      'coverThumbnailUrl': coverThumbnailUrl,
      'isCompleteDemo': isCompleteDemo,
      'isHiddenOrLesserKnown': isHiddenOrLesserKnown,
      if (openingInfo != null) 'openingInfo': openingInfo,
      if (accessibilityNotes != null) 'accessibilityNotes': accessibilityNotes,
      if (hazards != null) 'hazards': hazards,
      if (architecturalStyle != null) 'architecturalStyle': architecturalStyle,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'verificationLabel': verificationLabel.toJson(),
      'isApproved': isApproved,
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

class _PlaceImpl extends Place {
  _PlaceImpl({
    int? id,
    required String slug,
    required String name,
    required String subtitle,
    required String summary,
    required String era,
    required String yearBuiltLabel,
    required String category,
    required String areaName,
    required double latitude,
    required double longitude,
    int? discoveryRadiusMeters,
    required String coverImageUrl,
    required String coverThumbnailUrl,
    bool? isCompleteDemo,
    bool? isHiddenOrLesserKnown,
    String? openingInfo,
    String? accessibilityNotes,
    String? hazards,
    String? architecturalStyle,
    required String sourceName,
    required String sourceUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
    bool? isApproved,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         subtitle: subtitle,
         summary: summary,
         era: era,
         yearBuiltLabel: yearBuiltLabel,
         category: category,
         areaName: areaName,
         latitude: latitude,
         longitude: longitude,
         discoveryRadiusMeters: discoveryRadiusMeters,
         coverImageUrl: coverImageUrl,
         coverThumbnailUrl: coverThumbnailUrl,
         isCompleteDemo: isCompleteDemo,
         isHiddenOrLesserKnown: isHiddenOrLesserKnown,
         openingInfo: openingInfo,
         accessibilityNotes: accessibilityNotes,
         hazards: hazards,
         architecturalStyle: architecturalStyle,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         verificationLabel: verificationLabel,
         isApproved: isApproved,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Place copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? subtitle,
    String? summary,
    String? era,
    String? yearBuiltLabel,
    String? category,
    String? areaName,
    double? latitude,
    double? longitude,
    int? discoveryRadiusMeters,
    String? coverImageUrl,
    String? coverThumbnailUrl,
    bool? isCompleteDemo,
    bool? isHiddenOrLesserKnown,
    Object? openingInfo = _Undefined,
    Object? accessibilityNotes = _Undefined,
    Object? hazards = _Undefined,
    Object? architecturalStyle = _Undefined,
    String? sourceName,
    String? sourceUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
    bool? isApproved,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Place(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      summary: summary ?? this.summary,
      era: era ?? this.era,
      yearBuiltLabel: yearBuiltLabel ?? this.yearBuiltLabel,
      category: category ?? this.category,
      areaName: areaName ?? this.areaName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      discoveryRadiusMeters:
          discoveryRadiusMeters ?? this.discoveryRadiusMeters,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      coverThumbnailUrl: coverThumbnailUrl ?? this.coverThumbnailUrl,
      isCompleteDemo: isCompleteDemo ?? this.isCompleteDemo,
      isHiddenOrLesserKnown:
          isHiddenOrLesserKnown ?? this.isHiddenOrLesserKnown,
      openingInfo: openingInfo is String? ? openingInfo : this.openingInfo,
      accessibilityNotes: accessibilityNotes is String?
          ? accessibilityNotes
          : this.accessibilityNotes,
      hazards: hazards is String? ? hazards : this.hazards,
      architecturalStyle: architecturalStyle is String?
          ? architecturalStyle
          : this.architecturalStyle,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      verificationLabel: verificationLabel ?? this.verificationLabel,
      isApproved: isApproved ?? this.isApproved,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
