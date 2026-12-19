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

abstract class TimelineEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TimelineEvent._({
    this.id,
    required this.placeId,
    required this.yearSort,
    required this.yearLabel,
    bool? isApproximate,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.verificationLabel,
    required this.sourceName,
    required this.sourceUrl,
    int? sortOrder,
  }) : isApproximate = isApproximate ?? false,
       sortOrder = sortOrder ?? 0;

  factory TimelineEvent({
    int? id,
    required int placeId,
    required int yearSort,
    required String yearLabel,
    bool? isApproximate,
    required String title,
    required String description,
    String? imageUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    int? sortOrder,
  }) = _TimelineEventImpl;

  factory TimelineEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return TimelineEvent(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      yearSort: jsonSerialization['yearSort'] as int,
      yearLabel: jsonSerialization['yearLabel'] as String,
      isApproximate: jsonSerialization['isApproximate'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isApproximate']),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  int yearSort;

  String yearLabel;

  bool isApproximate;

  String title;

  String description;

  String? imageUrl;

  _isjawvgs.VerificationLabel verificationLabel;

  String sourceName;

  String sourceUrl;

  int sortOrder;

  /// Returns a shallow copy of this [TimelineEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TimelineEvent copyWith({
    int? id,
    int? placeId,
    int? yearSort,
    String? yearLabel,
    bool? isApproximate,
    String? title,
    String? description,
    String? imageUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TimelineEvent',
      if (id != null) 'id': id,
      'placeId': placeId,
      'yearSort': yearSort,
      'yearLabel': yearLabel,
      'isApproximate': isApproximate,
      'title': title,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TimelineEvent',
      if (id != null) 'id': id,
      'placeId': placeId,
      'yearSort': yearSort,
      'yearLabel': yearLabel,
      'isApproximate': isApproximate,
      'title': title,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TimelineEventImpl extends TimelineEvent {
  _TimelineEventImpl({
    int? id,
    required int placeId,
    required int yearSort,
    required String yearLabel,
    bool? isApproximate,
    required String title,
    required String description,
    String? imageUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    int? sortOrder,
  }) : super._(
         id: id,
         placeId: placeId,
         yearSort: yearSort,
         yearLabel: yearLabel,
         isApproximate: isApproximate,
         title: title,
         description: description,
         imageUrl: imageUrl,
         verificationLabel: verificationLabel,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [TimelineEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TimelineEvent copyWith({
    Object? id = _Undefined,
    int? placeId,
    int? yearSort,
    String? yearLabel,
    bool? isApproximate,
    String? title,
    String? description,
    Object? imageUrl = _Undefined,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    int? sortOrder,
  }) {
    return TimelineEvent(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      yearSort: yearSort ?? this.yearSort,
      yearLabel: yearLabel ?? this.yearLabel,
      isApproximate: isApproximate ?? this.isApproximate,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      verificationLabel: verificationLabel ?? this.verificationLabel,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
