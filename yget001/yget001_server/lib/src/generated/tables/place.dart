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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../enums/verification_label.dart' as _isjawvgs;

abstract class Place implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCompleteDemo']),
      isHiddenOrLesserKnown: jsonSerialization['isHiddenOrLesserKnown'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isApproved']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = PlaceTable();

  static const db = PlaceRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static PlaceInclude include() {
    return PlaceInclude._();
  }

  static PlaceIncludeList includeList({
    _is.WhereExpressionBuilder<PlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlaceTable>? orderBy,
    _is.OrderByListBuilder<PlaceTable>? orderByList,
    PlaceInclude? include,
  }) {
    return PlaceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Place.t),
      orderByList: orderByList?.call(Place.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class PlaceUpdateTable extends _is.UpdateTable<PlaceTable> {
  PlaceUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> subtitle(String value) => _is.ColumnValue(
    table.subtitle,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> era(String value) => _is.ColumnValue(
    table.era,
    value,
  );

  _is.ColumnValue<String, String> yearBuiltLabel(String value) =>
      _is.ColumnValue(
        table.yearBuiltLabel,
        value,
      );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> areaName(String value) => _is.ColumnValue(
    table.areaName,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<int, int> discoveryRadiusMeters(int value) => _is.ColumnValue(
    table.discoveryRadiusMeters,
    value,
  );

  _is.ColumnValue<String, String> coverImageUrl(String value) =>
      _is.ColumnValue(
        table.coverImageUrl,
        value,
      );

  _is.ColumnValue<String, String> coverThumbnailUrl(String value) =>
      _is.ColumnValue(
        table.coverThumbnailUrl,
        value,
      );

  _is.ColumnValue<bool, bool> isCompleteDemo(bool value) => _is.ColumnValue(
    table.isCompleteDemo,
    value,
  );

  _is.ColumnValue<bool, bool> isHiddenOrLesserKnown(bool value) =>
      _is.ColumnValue(
        table.isHiddenOrLesserKnown,
        value,
      );

  _is.ColumnValue<String, String> openingInfo(String? value) => _is.ColumnValue(
    table.openingInfo,
    value,
  );

  _is.ColumnValue<String, String> accessibilityNotes(String? value) =>
      _is.ColumnValue(
        table.accessibilityNotes,
        value,
      );

  _is.ColumnValue<String, String> hazards(String? value) => _is.ColumnValue(
    table.hazards,
    value,
  );

  _is.ColumnValue<String, String> architecturalStyle(String? value) =>
      _is.ColumnValue(
        table.architecturalStyle,
        value,
      );

  _is.ColumnValue<String, String> sourceName(String value) => _is.ColumnValue(
    table.sourceName,
    value,
  );

  _is.ColumnValue<String, String> sourceUrl(String value) => _is.ColumnValue(
    table.sourceUrl,
    value,
  );

  _is.ColumnValue<_isjawvgs.VerificationLabel, _isjawvgs.VerificationLabel>
  verificationLabel(_isjawvgs.VerificationLabel value) => _is.ColumnValue(
    table.verificationLabel,
    value,
  );

  _is.ColumnValue<bool, bool> isApproved(bool value) => _is.ColumnValue(
    table.isApproved,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PlaceTable extends _is.Table<int?> {
  PlaceTable({super.tableRelation}) : super(tableName: 'place') {
    updateTable = PlaceUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    subtitle = _is.ColumnString(
      'subtitle',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    era = _is.ColumnString(
      'era',
      this,
    );
    yearBuiltLabel = _is.ColumnString(
      'yearBuiltLabel',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    areaName = _is.ColumnString(
      'areaName',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    discoveryRadiusMeters = _is.ColumnInt(
      'discoveryRadiusMeters',
      this,
      hasDefault: true,
    );
    coverImageUrl = _is.ColumnString(
      'coverImageUrl',
      this,
    );
    coverThumbnailUrl = _is.ColumnString(
      'coverThumbnailUrl',
      this,
    );
    isCompleteDemo = _is.ColumnBool(
      'isCompleteDemo',
      this,
      hasDefault: true,
    );
    isHiddenOrLesserKnown = _is.ColumnBool(
      'isHiddenOrLesserKnown',
      this,
      hasDefault: true,
    );
    openingInfo = _is.ColumnString(
      'openingInfo',
      this,
    );
    accessibilityNotes = _is.ColumnString(
      'accessibilityNotes',
      this,
    );
    hazards = _is.ColumnString(
      'hazards',
      this,
    );
    architecturalStyle = _is.ColumnString(
      'architecturalStyle',
      this,
    );
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    sourceUrl = _is.ColumnString(
      'sourceUrl',
      this,
    );
    verificationLabel = _is.ColumnEnum(
      'verificationLabel',
      this,
      _is.EnumSerialization.byName,
    );
    isApproved = _is.ColumnBool(
      'isApproved',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final PlaceUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnString name;

  late final _is.ColumnString subtitle;

  late final _is.ColumnString summary;

  late final _is.ColumnString era;

  late final _is.ColumnString yearBuiltLabel;

  late final _is.ColumnString category;

  late final _is.ColumnString areaName;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnInt discoveryRadiusMeters;

  late final _is.ColumnString coverImageUrl;

  late final _is.ColumnString coverThumbnailUrl;

  late final _is.ColumnBool isCompleteDemo;

  late final _is.ColumnBool isHiddenOrLesserKnown;

  late final _is.ColumnString openingInfo;

  late final _is.ColumnString accessibilityNotes;

  late final _is.ColumnString hazards;

  late final _is.ColumnString architecturalStyle;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnEnum<_isjawvgs.VerificationLabel> verificationLabel;

  late final _is.ColumnBool isApproved;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    name,
    subtitle,
    summary,
    era,
    yearBuiltLabel,
    category,
    areaName,
    latitude,
    longitude,
    discoveryRadiusMeters,
    coverImageUrl,
    coverThumbnailUrl,
    isCompleteDemo,
    isHiddenOrLesserKnown,
    openingInfo,
    accessibilityNotes,
    hazards,
    architecturalStyle,
    sourceName,
    sourceUrl,
    verificationLabel,
    isApproved,
    createdAt,
    updatedAt,
  ];
}

class PlaceInclude extends _is.IncludeObject {
  PlaceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Place.t;
}

class PlaceIncludeList extends _is.IncludeList {
  PlaceIncludeList._({
    _is.WhereExpressionBuilder<PlaceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Place.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Place.t;
}

class PlaceRepository {
  const PlaceRepository._();

  /// Returns a list of [Place]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Place>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlaceTable>? orderBy,
    _is.OrderByListBuilder<PlaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Place>(
      where: where?.call(Place.t),
      orderBy: orderBy?.call(Place.t),
      orderByList: orderByList?.call(Place.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Place]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Place.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Place>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlaceTable>? orderBy,
    _is.OrderByListBuilder<PlaceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Place>(
      where: where?.call(Place.t),
      orderBy: orderBy?.call(Place.t),
      orderByList: orderByList?.call(Place.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Place] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Place?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlaceTable>? where,
    int? offset,
    _is.OrderByBuilder<PlaceTable>? orderBy,
    _is.OrderByListBuilder<PlaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Place>(
      where: where?.call(Place.t),
      orderBy: orderBy?.call(Place.t),
      orderByList: orderByList?.call(Place.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Place] by its [id] or null if no such row exists.
  Future<Place?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Place>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Place]s in the list and returns the inserted rows.
  ///
  /// The returned [Place]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Place>> insert(
    _is.DatabaseSession session,
    List<Place> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Place>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Place] and returns the inserted row.
  ///
  /// The returned [Place] will have its `id` field set.
  Future<Place> insertRow(
    _is.DatabaseSession session,
    Place row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Place>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Place]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Place]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Place>> upsert(
    _is.DatabaseSession session,
    List<Place> rows, {
    required _is.ColumnSelections<PlaceTable> conflictColumns,
    _is.ColumnSelections<PlaceTable>? updateColumns,
    _is.WhereExpressionBuilder<PlaceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Place>(
      rows,
      conflictColumns: conflictColumns(Place.t),
      updateColumns: updateColumns?.call(Place.t),
      updateWhere: updateWhere?.call(Place.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Place] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Place] will have its `id` field set.
  Future<Place?> upsertRow(
    _is.DatabaseSession session,
    Place row, {
    required _is.ColumnSelections<PlaceTable> conflictColumns,
    _is.ColumnSelections<PlaceTable>? updateColumns,
    _is.WhereExpressionBuilder<PlaceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Place>(
      row,
      conflictColumns: conflictColumns(Place.t),
      updateColumns: updateColumns?.call(Place.t),
      updateWhere: updateWhere?.call(Place.t),
      transaction: transaction,
    );
  }

  /// Updates all [Place]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Place>> update(
    _is.DatabaseSession session,
    List<Place> rows, {
    _is.ColumnSelections<PlaceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Place>(
      rows,
      columns: columns?.call(Place.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Place]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Place> updateRow(
    _is.DatabaseSession session,
    Place row, {
    _is.ColumnSelections<PlaceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Place>(
      row,
      columns: columns?.call(Place.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Place] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Place?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlaceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Place>(
      id,
      columnValues: columnValues(Place.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Place]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Place>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlaceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlaceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlaceTable>? orderBy,
    _is.OrderByListBuilder<PlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Place>(
      columnValues: columnValues(Place.t.updateTable),
      where: where(Place.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Place.t),
      orderByList: orderByList?.call(Place.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Place]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Place>> delete(
    _is.DatabaseSession session,
    List<Place> rows, {
    _is.OrderByBuilder<PlaceTable>? orderBy,
    _is.OrderByListBuilder<PlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Place>(
      rows,
      orderBy: orderBy?.call(Place.t),
      orderByList: orderByList?.call(Place.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Place].
  Future<Place> deleteRow(
    _is.DatabaseSession session,
    Place row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Place>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Place>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlaceTable> where,
    _is.OrderByBuilder<PlaceTable>? orderBy,
    _is.OrderByListBuilder<PlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Place>(
      where: where(Place.t),
      orderBy: orderBy?.call(Place.t),
      orderByList: orderByList?.call(Place.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlaceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Place>(
      where: where?.call(Place.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Place] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlaceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Place>(
      where: where(Place.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
