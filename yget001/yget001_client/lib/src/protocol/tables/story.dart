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
import '../enums/story_category.dart' as _iw6i3ix9;
import '../enums/verification_label.dart' as _isjawvgs;

abstract class Story
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Story._({
    this.id,
    required this.placeId,
    required this.title,
    required this.category,
    required this.summary,
    required this.bodyMarkdown,
    required this.heroImageUrl,
    int? readTimeMinutes,
    required this.verificationLabel,
    required this.sourceName,
    required this.sourceUrl,
    required this.authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) : readTimeMinutes = readTimeMinutes ?? 3,
       isPublished = isPublished ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Story({
    int? id,
    required int placeId,
    required String title,
    required _iw6i3ix9.StoryCategory category,
    required String summary,
    required String bodyMarkdown,
    required String heroImageUrl,
    int? readTimeMinutes,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    required String authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) = _StoryImpl;

  factory Story.fromJson(Map<String, dynamic> jsonSerialization) {
    return Story(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      title: jsonSerialization['title'] as String,
      category: _iw6i3ix9.StoryCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      summary: jsonSerialization['summary'] as String,
      bodyMarkdown: jsonSerialization['bodyMarkdown'] as String,
      heroImageUrl: jsonSerialization['heroImageUrl'] as String,
      readTimeMinutes: jsonSerialization['readTimeMinutes'] as int?,
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      authorName: jsonSerialization['authorName'] as String,
      isPublished: jsonSerialization['isPublished'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPublished']),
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

  String title;

  _iw6i3ix9.StoryCategory category;

  String summary;

  String bodyMarkdown;

  String heroImageUrl;

  int readTimeMinutes;

  _isjawvgs.VerificationLabel verificationLabel;

  String sourceName;

  String sourceUrl;

  String authorName;

  bool isPublished;

  DateTime createdAt;

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Story copyWith({
    int? id,
    int? placeId,
    String? title,
    _iw6i3ix9.StoryCategory? category,
    String? summary,
    String? bodyMarkdown,
    String? heroImageUrl,
    int? readTimeMinutes,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    String? authorName,
    bool? isPublished,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'category': category.toJson(),
      'summary': summary,
      'bodyMarkdown': bodyMarkdown,
      'heroImageUrl': heroImageUrl,
      'readTimeMinutes': readTimeMinutes,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'authorName': authorName,
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'category': category.toJson(),
      'summary': summary,
      'bodyMarkdown': bodyMarkdown,
      'heroImageUrl': heroImageUrl,
      'readTimeMinutes': readTimeMinutes,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'authorName': authorName,
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryImpl extends Story {
  _StoryImpl({
    int? id,
    required int placeId,
    required String title,
    required _iw6i3ix9.StoryCategory category,
    required String summary,
    required String bodyMarkdown,
    required String heroImageUrl,
    int? readTimeMinutes,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    required String authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         title: title,
         category: category,
         summary: summary,
         bodyMarkdown: bodyMarkdown,
         heroImageUrl: heroImageUrl,
         readTimeMinutes: readTimeMinutes,
         verificationLabel: verificationLabel,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         authorName: authorName,
         isPublished: isPublished,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Story copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? title,
    _iw6i3ix9.StoryCategory? category,
    String? summary,
    String? bodyMarkdown,
    String? heroImageUrl,
    int? readTimeMinutes,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    String? authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) {
    return Story(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      title: title ?? this.title,
      category: category ?? this.category,
      summary: summary ?? this.summary,
      bodyMarkdown: bodyMarkdown ?? this.bodyMarkdown,
      heroImageUrl: heroImageUrl ?? this.heroImageUrl,
      readTimeMinutes: readTimeMinutes ?? this.readTimeMinutes,
      verificationLabel: verificationLabel ?? this.verificationLabel,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      authorName: authorName ?? this.authorName,
      isPublished: isPublished ?? this.isPublished,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
