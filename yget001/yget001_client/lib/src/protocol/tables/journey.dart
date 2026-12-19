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

abstract class Journey
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Journey._({
    this.id,
    required this.slug,
    required this.title,
    required this.subtitle,
    required this.durationMinutes,
    required this.distanceKm,
    required this.difficulty,
    required this.theme,
    required this.coverImageUrl,
    bool? isDraft,
    this.ownerUserId,
    DateTime? createdAt,
  }) : isDraft = isDraft ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Journey({
    int? id,
    required String slug,
    required String title,
    required String subtitle,
    required int durationMinutes,
    required double distanceKm,
    required String difficulty,
    required String theme,
    required String coverImageUrl,
    bool? isDraft,
    String? ownerUserId,
    DateTime? createdAt,
  }) = _JourneyImpl;

  factory Journey.fromJson(Map<String, dynamic> jsonSerialization) {
    return Journey(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      subtitle: jsonSerialization['subtitle'] as String,
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      difficulty: jsonSerialization['difficulty'] as String,
      theme: jsonSerialization['theme'] as String,
      coverImageUrl: jsonSerialization['coverImageUrl'] as String,
      isDraft: jsonSerialization['isDraft'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDraft']),
      ownerUserId: jsonSerialization['ownerUserId'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String title;

  String subtitle;

  int durationMinutes;

  double distanceKm;

  String difficulty;

  String theme;

  String coverImageUrl;

  bool isDraft;

  String? ownerUserId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Journey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Journey copyWith({
    int? id,
    String? slug,
    String? title,
    String? subtitle,
    int? durationMinutes,
    double? distanceKm,
    String? difficulty,
    String? theme,
    String? coverImageUrl,
    bool? isDraft,
    String? ownerUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Journey',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'subtitle': subtitle,
      'durationMinutes': durationMinutes,
      'distanceKm': distanceKm,
      'difficulty': difficulty,
      'theme': theme,
      'coverImageUrl': coverImageUrl,
      'isDraft': isDraft,
      if (ownerUserId != null) 'ownerUserId': ownerUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Journey',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'subtitle': subtitle,
      'durationMinutes': durationMinutes,
      'distanceKm': distanceKm,
      'difficulty': difficulty,
      'theme': theme,
      'coverImageUrl': coverImageUrl,
      'isDraft': isDraft,
      if (ownerUserId != null) 'ownerUserId': ownerUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JourneyImpl extends Journey {
  _JourneyImpl({
    int? id,
    required String slug,
    required String title,
    required String subtitle,
    required int durationMinutes,
    required double distanceKm,
    required String difficulty,
    required String theme,
    required String coverImageUrl,
    bool? isDraft,
    String? ownerUserId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         subtitle: subtitle,
         durationMinutes: durationMinutes,
         distanceKm: distanceKm,
         difficulty: difficulty,
         theme: theme,
         coverImageUrl: coverImageUrl,
         isDraft: isDraft,
         ownerUserId: ownerUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Journey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Journey copyWith({
    Object? id = _Undefined,
    String? slug,
    String? title,
    String? subtitle,
    int? durationMinutes,
    double? distanceKm,
    String? difficulty,
    String? theme,
    String? coverImageUrl,
    bool? isDraft,
    Object? ownerUserId = _Undefined,
    DateTime? createdAt,
  }) {
    return Journey(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      distanceKm: distanceKm ?? this.distanceKm,
      difficulty: difficulty ?? this.difficulty,
      theme: theme ?? this.theme,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      isDraft: isDraft ?? this.isDraft,
      ownerUserId: ownerUserId is String? ? ownerUserId : this.ownerUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
