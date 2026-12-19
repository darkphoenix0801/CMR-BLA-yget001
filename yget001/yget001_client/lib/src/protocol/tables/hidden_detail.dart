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

abstract class HiddenDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HiddenDetail._({
    this.id,
    required this.placeId,
    this.assetId,
    required this.number,
    required this.title,
    required this.description,
    required this.historicalContext,
    required this.normalizedX,
    required this.normalizedY,
    this.imageUrl,
    required this.sourceName,
    required this.sourceUrl,
    required this.verificationLabel,
  });

  factory HiddenDetail({
    int? id,
    required int placeId,
    int? assetId,
    required int number,
    required String title,
    required String description,
    required String historicalContext,
    required double normalizedX,
    required double normalizedY,
    String? imageUrl,
    required String sourceName,
    required String sourceUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
  }) = _HiddenDetailImpl;

  factory HiddenDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return HiddenDetail(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      assetId: jsonSerialization['assetId'] as int?,
      number: jsonSerialization['number'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      historicalContext: jsonSerialization['historicalContext'] as String,
      normalizedX: (jsonSerialization['normalizedX'] as num).toDouble(),
      normalizedY: (jsonSerialization['normalizedY'] as num).toDouble(),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  int? assetId;

  int number;

  String title;

  String description;

  String historicalContext;

  double normalizedX;

  double normalizedY;

  String? imageUrl;

  String sourceName;

  String sourceUrl;

  _isjawvgs.VerificationLabel verificationLabel;

  /// Returns a shallow copy of this [HiddenDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HiddenDetail copyWith({
    int? id,
    int? placeId,
    int? assetId,
    int? number,
    String? title,
    String? description,
    String? historicalContext,
    double? normalizedX,
    double? normalizedY,
    String? imageUrl,
    String? sourceName,
    String? sourceUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HiddenDetail',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (assetId != null) 'assetId': assetId,
      'number': number,
      'title': title,
      'description': description,
      'historicalContext': historicalContext,
      'normalizedX': normalizedX,
      'normalizedY': normalizedY,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'verificationLabel': verificationLabel.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HiddenDetail',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (assetId != null) 'assetId': assetId,
      'number': number,
      'title': title,
      'description': description,
      'historicalContext': historicalContext,
      'normalizedX': normalizedX,
      'normalizedY': normalizedY,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'verificationLabel': verificationLabel.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HiddenDetailImpl extends HiddenDetail {
  _HiddenDetailImpl({
    int? id,
    required int placeId,
    int? assetId,
    required int number,
    required String title,
    required String description,
    required String historicalContext,
    required double normalizedX,
    required double normalizedY,
    String? imageUrl,
    required String sourceName,
    required String sourceUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
  }) : super._(
         id: id,
         placeId: placeId,
         assetId: assetId,
         number: number,
         title: title,
         description: description,
         historicalContext: historicalContext,
         normalizedX: normalizedX,
         normalizedY: normalizedY,
         imageUrl: imageUrl,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         verificationLabel: verificationLabel,
       );

  /// Returns a shallow copy of this [HiddenDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HiddenDetail copyWith({
    Object? id = _Undefined,
    int? placeId,
    Object? assetId = _Undefined,
    int? number,
    String? title,
    String? description,
    String? historicalContext,
    double? normalizedX,
    double? normalizedY,
    Object? imageUrl = _Undefined,
    String? sourceName,
    String? sourceUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
  }) {
    return HiddenDetail(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      assetId: assetId is int? ? assetId : this.assetId,
      number: number ?? this.number,
      title: title ?? this.title,
      description: description ?? this.description,
      historicalContext: historicalContext ?? this.historicalContext,
      normalizedX: normalizedX ?? this.normalizedX,
      normalizedY: normalizedY ?? this.normalizedY,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      verificationLabel: verificationLabel ?? this.verificationLabel,
    );
  }
}
