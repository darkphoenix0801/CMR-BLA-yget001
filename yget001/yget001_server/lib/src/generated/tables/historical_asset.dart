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
import '../enums/asset_badge.dart' as _impbnt86;
import '../enums/verification_label.dart' as _isjawvgs;

abstract class HistoricalAsset
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(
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
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isPrimaryReference'],
            ),
      sortOrder: jsonSerialization['sortOrder'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = HistoricalAssetTable();

  static const db = HistoricalAssetRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HistoricalAsset]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static HistoricalAssetInclude include() {
    return HistoricalAssetInclude._();
  }

  static HistoricalAssetIncludeList includeList({
    _is.WhereExpressionBuilder<HistoricalAssetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalAssetTable>? orderBy,
    _is.OrderByListBuilder<HistoricalAssetTable>? orderByList,
    HistoricalAssetInclude? include,
  }) {
    return HistoricalAssetIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HistoricalAsset.t),
      orderByList: orderByList?.call(HistoricalAsset.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class HistoricalAssetUpdateTable extends _is.UpdateTable<HistoricalAssetTable> {
  HistoricalAssetUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<int, int> yearSort(int value) => _is.ColumnValue(
    table.yearSort,
    value,
  );

  _is.ColumnValue<String, String> yearLabel(String value) => _is.ColumnValue(
    table.yearLabel,
    value,
  );

  _is.ColumnValue<bool, bool> isApproximateDate(bool value) => _is.ColumnValue(
    table.isApproximateDate,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> thumbnailUrl(String value) => _is.ColumnValue(
    table.thumbnailUrl,
    value,
  );

  _is.ColumnValue<_impbnt86.AssetBadge, _impbnt86.AssetBadge> assetBadge(
    _impbnt86.AssetBadge value,
  ) => _is.ColumnValue(
    table.assetBadge,
    value,
  );

  _is.ColumnValue<_isjawvgs.VerificationLabel, _isjawvgs.VerificationLabel>
  verificationLabel(_isjawvgs.VerificationLabel value) => _is.ColumnValue(
    table.verificationLabel,
    value,
  );

  _is.ColumnValue<String, String> author(String value) => _is.ColumnValue(
    table.author,
    value,
  );

  _is.ColumnValue<String, String> collection(String value) => _is.ColumnValue(
    table.collection,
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

  _is.ColumnValue<String, String> license(String value) => _is.ColumnValue(
    table.license,
    value,
  );

  _is.ColumnValue<String, String> attributionText(String value) =>
      _is.ColumnValue(
        table.attributionText,
        value,
      );

  _is.ColumnValue<String, String> changeNote(String value) => _is.ColumnValue(
    table.changeNote,
    value,
  );

  _is.ColumnValue<bool, bool> isPrimaryReference(bool value) => _is.ColumnValue(
    table.isPrimaryReference,
    value,
  );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class HistoricalAssetTable extends _is.Table<int?> {
  HistoricalAssetTable({super.tableRelation})
    : super(tableName: 'historical_asset') {
    updateTable = HistoricalAssetUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    yearSort = _is.ColumnInt(
      'yearSort',
      this,
    );
    yearLabel = _is.ColumnString(
      'yearLabel',
      this,
    );
    isApproximateDate = _is.ColumnBool(
      'isApproximateDate',
      this,
      hasDefault: true,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    thumbnailUrl = _is.ColumnString(
      'thumbnailUrl',
      this,
    );
    assetBadge = _is.ColumnEnum(
      'assetBadge',
      this,
      _is.EnumSerialization.byName,
    );
    verificationLabel = _is.ColumnEnum(
      'verificationLabel',
      this,
      _is.EnumSerialization.byName,
    );
    author = _is.ColumnString(
      'author',
      this,
    );
    collection = _is.ColumnString(
      'collection',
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
    license = _is.ColumnString(
      'license',
      this,
    );
    attributionText = _is.ColumnString(
      'attributionText',
      this,
    );
    changeNote = _is.ColumnString(
      'changeNote',
      this,
    );
    isPrimaryReference = _is.ColumnBool(
      'isPrimaryReference',
      this,
      hasDefault: true,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final HistoricalAssetUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnString title;

  late final _is.ColumnInt yearSort;

  late final _is.ColumnString yearLabel;

  late final _is.ColumnBool isApproximateDate;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString thumbnailUrl;

  late final _is.ColumnEnum<_impbnt86.AssetBadge> assetBadge;

  late final _is.ColumnEnum<_isjawvgs.VerificationLabel> verificationLabel;

  late final _is.ColumnString author;

  late final _is.ColumnString collection;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnString license;

  late final _is.ColumnString attributionText;

  late final _is.ColumnString changeNote;

  late final _is.ColumnBool isPrimaryReference;

  late final _is.ColumnInt sortOrder;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    title,
    yearSort,
    yearLabel,
    isApproximateDate,
    imageUrl,
    thumbnailUrl,
    assetBadge,
    verificationLabel,
    author,
    collection,
    sourceName,
    sourceUrl,
    license,
    attributionText,
    changeNote,
    isPrimaryReference,
    sortOrder,
    createdAt,
  ];
}

class HistoricalAssetInclude extends _is.IncludeObject {
  HistoricalAssetInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HistoricalAsset.t;
}

class HistoricalAssetIncludeList extends _is.IncludeList {
  HistoricalAssetIncludeList._({
    _is.WhereExpressionBuilder<HistoricalAssetTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HistoricalAsset.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HistoricalAsset.t;
}

class HistoricalAssetRepository {
  const HistoricalAssetRepository._();

  /// Returns a list of [HistoricalAsset]s matching the given query parameters.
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
  Future<List<HistoricalAsset>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalAssetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalAssetTable>? orderBy,
    _is.OrderByListBuilder<HistoricalAssetTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HistoricalAsset>(
      where: where?.call(HistoricalAsset.t),
      orderBy: orderBy?.call(HistoricalAsset.t),
      orderByList: orderByList?.call(HistoricalAsset.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HistoricalAsset]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HistoricalAsset.t`.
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
  _ida.Stream<List<HistoricalAsset>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalAssetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalAssetTable>? orderBy,
    _is.OrderByListBuilder<HistoricalAssetTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HistoricalAsset>(
      where: where?.call(HistoricalAsset.t),
      orderBy: orderBy?.call(HistoricalAsset.t),
      orderByList: orderByList?.call(HistoricalAsset.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HistoricalAsset] matching the given query parameters.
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
  Future<HistoricalAsset?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalAssetTable>? where,
    int? offset,
    _is.OrderByBuilder<HistoricalAssetTable>? orderBy,
    _is.OrderByListBuilder<HistoricalAssetTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HistoricalAsset>(
      where: where?.call(HistoricalAsset.t),
      orderBy: orderBy?.call(HistoricalAsset.t),
      orderByList: orderByList?.call(HistoricalAsset.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HistoricalAsset] by its [id] or null if no such row exists.
  Future<HistoricalAsset?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HistoricalAsset>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HistoricalAsset]s in the list and returns the inserted rows.
  ///
  /// The returned [HistoricalAsset]s will have their `id` fields set.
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
  Future<List<HistoricalAsset>> insert(
    _is.DatabaseSession session,
    List<HistoricalAsset> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HistoricalAsset>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HistoricalAsset] and returns the inserted row.
  ///
  /// The returned [HistoricalAsset] will have its `id` field set.
  Future<HistoricalAsset> insertRow(
    _is.DatabaseSession session,
    HistoricalAsset row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HistoricalAsset>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HistoricalAsset]s in the list and returns the resulting rows.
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
  /// The returned [HistoricalAsset]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HistoricalAsset>> upsert(
    _is.DatabaseSession session,
    List<HistoricalAsset> rows, {
    required _is.ColumnSelections<HistoricalAssetTable> conflictColumns,
    _is.ColumnSelections<HistoricalAssetTable>? updateColumns,
    _is.WhereExpressionBuilder<HistoricalAssetTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HistoricalAsset>(
      rows,
      conflictColumns: conflictColumns(HistoricalAsset.t),
      updateColumns: updateColumns?.call(HistoricalAsset.t),
      updateWhere: updateWhere?.call(HistoricalAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HistoricalAsset] and returns the resulting row.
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
  /// The returned [HistoricalAsset] will have its `id` field set.
  Future<HistoricalAsset?> upsertRow(
    _is.DatabaseSession session,
    HistoricalAsset row, {
    required _is.ColumnSelections<HistoricalAssetTable> conflictColumns,
    _is.ColumnSelections<HistoricalAssetTable>? updateColumns,
    _is.WhereExpressionBuilder<HistoricalAssetTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HistoricalAsset>(
      row,
      conflictColumns: conflictColumns(HistoricalAsset.t),
      updateColumns: updateColumns?.call(HistoricalAsset.t),
      updateWhere: updateWhere?.call(HistoricalAsset.t),
      transaction: transaction,
    );
  }

  /// Updates all [HistoricalAsset]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HistoricalAsset>> update(
    _is.DatabaseSession session,
    List<HistoricalAsset> rows, {
    _is.ColumnSelections<HistoricalAssetTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HistoricalAsset>(
      rows,
      columns: columns?.call(HistoricalAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HistoricalAsset]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HistoricalAsset> updateRow(
    _is.DatabaseSession session,
    HistoricalAsset row, {
    _is.ColumnSelections<HistoricalAssetTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HistoricalAsset>(
      row,
      columns: columns?.call(HistoricalAsset.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HistoricalAsset] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HistoricalAsset?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HistoricalAssetUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HistoricalAsset>(
      id,
      columnValues: columnValues(HistoricalAsset.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HistoricalAsset]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HistoricalAsset>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HistoricalAssetUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<HistoricalAssetTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalAssetTable>? orderBy,
    _is.OrderByListBuilder<HistoricalAssetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HistoricalAsset>(
      columnValues: columnValues(HistoricalAsset.t.updateTable),
      where: where(HistoricalAsset.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HistoricalAsset.t),
      orderByList: orderByList?.call(HistoricalAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HistoricalAsset]s in the list and returns the deleted rows.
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
  Future<List<HistoricalAsset>> delete(
    _is.DatabaseSession session,
    List<HistoricalAsset> rows, {
    _is.OrderByBuilder<HistoricalAssetTable>? orderBy,
    _is.OrderByListBuilder<HistoricalAssetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HistoricalAsset>(
      rows,
      orderBy: orderBy?.call(HistoricalAsset.t),
      orderByList: orderByList?.call(HistoricalAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HistoricalAsset].
  Future<HistoricalAsset> deleteRow(
    _is.DatabaseSession session,
    HistoricalAsset row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HistoricalAsset>(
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
  Future<List<HistoricalAsset>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HistoricalAssetTable> where,
    _is.OrderByBuilder<HistoricalAssetTable>? orderBy,
    _is.OrderByListBuilder<HistoricalAssetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HistoricalAsset>(
      where: where(HistoricalAsset.t),
      orderBy: orderBy?.call(HistoricalAsset.t),
      orderByList: orderByList?.call(HistoricalAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalAssetTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HistoricalAsset>(
      where: where?.call(HistoricalAsset.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HistoricalAsset] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HistoricalAssetTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HistoricalAsset>(
      where: where(HistoricalAsset.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
