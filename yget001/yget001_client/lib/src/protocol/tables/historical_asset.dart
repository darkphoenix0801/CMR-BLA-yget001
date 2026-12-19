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
import '../enums/asset_badge.dart' as _impbnt86;
import '../enums/verification_label.dart' as _isjawvgs;

abstract class HistoricalAsset
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoricalAsset._({
    this.id,
    required this.placeId,
    required this.title,
    required this.yearSort,
    required this.yearLabel,
    bool? isApproximateDate,
    required this.imageUrl,
    required this.thumbnailUrl,
    required this.assetBadge,
    required this.verificationLabel,
    required this.author,
    required this.collection,
    required this.sourceName,
    required this.sourceUrl,
    required this.license,
    required this.attributionText,
    required this.changeNote,
    bool? isPrimaryReference,
    int? sortOrder,
    DateTime? createdAt,
  }) : isApproximateDate = isApproximateDate ?? false,
       isPrimaryReference = isPrimaryReference ?? false,
       sortOrder = sortOrder ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory HistoricalAsset({
    int? id,
    required int placeId,
    required String title,
    required int yearSort,
    required String yearLabel,
    bool? isApproximateDate,
    required String imageUrl,
    required String thumbnailUrl,
    required _impbnt86.AssetBadge assetBadge,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String author,
    required String collection,
    required String sourceName,
    required String sourceUrl,
    required String license,
    required String attributionText,
    required String changeNote,
    bool? isPrimaryReference,
    int? sortOrder,
    DateTime? createdAt,
  }) = _HistoricalAssetImpl;

  factory HistoricalAsset.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoricalAsset(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      title: jsonSerialization['title'] as String,
      yearSort: jsonSerialization['yearSort'] as int,
      yearLabel: jsonSerialization['yearLabel'] as String,
      isApproximateDate: jsonSerialization['isApproximateDate'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isApproximateDate'],
            ),
      imageUrl: jsonSerialization['imageUrl'] as String,
      thumbnailUrl: jsonSerialization['thumbnailUrl'] as String,
      assetBadge: _impbnt86.AssetBadge.fromJson(
        (jsonSerialization['assetBadge'] as String),
      ),
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
      author: jsonSerialization['author'] as String,
      collection: jsonSerialization['collection'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      license: jsonSerialization['license'] as String,
      attributionText: jsonSerialization['attributionText'] as String,
      changeNote: jsonSerialization['changeNote'] as String,
      isPrimaryReference: jsonSerialization['isPrimaryReference'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isPrimaryReference'],
            ),
      sortOrder: jsonSerialization['sortOrder'] as int?,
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

  int yearSort;

  String yearLabel;

  bool isApproximateDate;

  String imageUrl;

  String thumbnailUrl;

  _impbnt86.AssetBadge assetBadge;

  _isjawvgs.VerificationLabel verificationLabel;

  String author;

  String collection;

  String sourceName;

  String sourceUrl;

  String license;

  String attributionText;

  String changeNote;

  bool isPrimaryReference;

  int sortOrder;

  DateTime createdAt;

  /// Returns a shallow copy of this [HistoricalAsset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoricalAsset copyWith({
    int? id,
    int? placeId,
    String? title,
    int? yearSort,
    String? yearLabel,
    bool? isApproximateDate,
    String? imageUrl,
    String? thumbnailUrl,
    _impbnt86.AssetBadge? assetBadge,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? author,
    String? collection,
    String? sourceName,
    String? sourceUrl,
    String? license,
    String? attributionText,
    String? changeNote,
    bool? isPrimaryReference,
    int? sortOrder,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoricalAsset',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'yearSort': yearSort,
      'yearLabel': yearLabel,
      'isApproximateDate': isApproximateDate,
      'imageUrl': imageUrl,
      'thumbnailUrl': thumbnailUrl,
      'assetBadge': assetBadge.toJson(),
      'verificationLabel': verificationLabel.toJson(),
      'author': author,
      'collection': collection,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'license': license,
      'attributionText': attributionText,
      'changeNote': changeNote,
      'isPrimaryReference': isPrimaryReference,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoricalAsset',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'yearSort': yearSort,
      'yearLabel': yearLabel,
      'isApproximateDate': isApproximateDate,
      'imageUrl': imageUrl,
      'thumbnailUrl': thumbnailUrl,
      'assetBadge': assetBadge.toJson(),
      'verificationLabel': verificationLabel.toJson(),
      'author': author,
      'collection': collection,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'license': license,
      'attributionText': attributionText,
      'changeNote': changeNote,
      'isPrimaryReference': isPrimaryReference,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HistoricalAssetImpl extends HistoricalAsset {
  _HistoricalAssetImpl({
    int? id,
    required int placeId,
    required String title,
    required int yearSort,
    required String yearLabel,
    bool? isApproximateDate,
    required String imageUrl,
    required String thumbnailUrl,
    required _impbnt86.AssetBadge assetBadge,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String author,
    required String collection,
    required String sourceName,
    required String sourceUrl,
    required String license,
    required String attributionText,
    required String changeNote,
    bool? isPrimaryReference,
    int? sortOrder,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         title: title,
         yearSort: yearSort,
         yearLabel: yearLabel,
         isApproximateDate: isApproximateDate,
         imageUrl: imageUrl,
         thumbnailUrl: thumbnailUrl,
         assetBadge: assetBadge,
         verificationLabel: verificationLabel,
         author: author,
         collection: collection,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         license: license,
         attributionText: attributionText,
         changeNote: changeNote,
         isPrimaryReference: isPrimaryReference,
         sortOrder: sortOrder,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HistoricalAsset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoricalAsset copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? title,
    int? yearSort,
    String? yearLabel,
    bool? isApproximateDate,
    String? imageUrl,
    String? thumbnailUrl,
    _impbnt86.AssetBadge? assetBadge,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? author,
    String? collection,
    String? sourceName,
    String? sourceUrl,
    String? license,
    String? attributionText,
    String? changeNote,
    bool? isPrimaryReference,
    int? sortOrder,
    DateTime? createdAt,
  }) {
    return HistoricalAsset(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      title: title ?? this.title,
      yearSort: yearSort ?? this.yearSort,
      yearLabel: yearLabel ?? this.yearLabel,
      isApproximateDate: isApproximateDate ?? this.isApproximateDate,
      imageUrl: imageUrl ?? this.imageUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      assetBadge: assetBadge ?? this.assetBadge,
      verificationLabel: verificationLabel ?? this.verificationLabel,
      author: author ?? this.author,
      collection: collection ?? this.collection,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      license: license ?? this.license,
      attributionText: attributionText ?? this.attributionText,
      changeNote: changeNote ?? this.changeNote,
      isPrimaryReference: isPrimaryReference ?? this.isPrimaryReference,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
