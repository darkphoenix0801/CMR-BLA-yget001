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

abstract class HiddenDetail
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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

  static final t = HiddenDetailTable();

  static const db = HiddenDetailRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HiddenDetail]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static HiddenDetailInclude include() {
    return HiddenDetailInclude._();
  }

  static HiddenDetailIncludeList includeList({
    _is.WhereExpressionBuilder<HiddenDetailTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HiddenDetailTable>? orderBy,
    _is.OrderByListBuilder<HiddenDetailTable>? orderByList,
    HiddenDetailInclude? include,
  }) {
    return HiddenDetailIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HiddenDetail.t),
      orderByList: orderByList?.call(HiddenDetail.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class HiddenDetailUpdateTable extends _is.UpdateTable<HiddenDetailTable> {
  HiddenDetailUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<int, int> assetId(int? value) => _is.ColumnValue(
    table.assetId,
    value,
  );

  _is.ColumnValue<int, int> number(int value) => _is.ColumnValue(
    table.number,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> historicalContext(String value) =>
      _is.ColumnValue(
        table.historicalContext,
        value,
      );

  _is.ColumnValue<double, double> normalizedX(double value) => _is.ColumnValue(
    table.normalizedX,
    value,
  );

  _is.ColumnValue<double, double> normalizedY(double value) => _is.ColumnValue(
    table.normalizedY,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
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
}

class HiddenDetailTable extends _is.Table<int?> {
  HiddenDetailTable({super.tableRelation}) : super(tableName: 'hidden_detail') {
    updateTable = HiddenDetailUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    assetId = _is.ColumnInt(
      'assetId',
      this,
    );
    number = _is.ColumnInt(
      'number',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    historicalContext = _is.ColumnString(
      'historicalContext',
      this,
    );
    normalizedX = _is.ColumnDouble(
      'normalizedX',
      this,
    );
    normalizedY = _is.ColumnDouble(
      'normalizedY',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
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
  }

  late final HiddenDetailUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnInt assetId;

  late final _is.ColumnInt number;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString historicalContext;

  late final _is.ColumnDouble normalizedX;

  late final _is.ColumnDouble normalizedY;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnEnum<_isjawvgs.VerificationLabel> verificationLabel;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    assetId,
    number,
    title,
    description,
    historicalContext,
    normalizedX,
    normalizedY,
    imageUrl,
    sourceName,
    sourceUrl,
    verificationLabel,
  ];
}

class HiddenDetailInclude extends _is.IncludeObject {
  HiddenDetailInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HiddenDetail.t;
}

class HiddenDetailIncludeList extends _is.IncludeList {
  HiddenDetailIncludeList._({
    _is.WhereExpressionBuilder<HiddenDetailTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HiddenDetail.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HiddenDetail.t;
}

class HiddenDetailRepository {
  const HiddenDetailRepository._();

  /// Returns a list of [HiddenDetail]s matching the given query parameters.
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
  Future<List<HiddenDetail>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HiddenDetailTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HiddenDetailTable>? orderBy,
    _is.OrderByListBuilder<HiddenDetailTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HiddenDetail>(
      where: where?.call(HiddenDetail.t),
      orderBy: orderBy?.call(HiddenDetail.t),
      orderByList: orderByList?.call(HiddenDetail.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HiddenDetail]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HiddenDetail.t`.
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
  _ida.Stream<List<HiddenDetail>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HiddenDetailTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HiddenDetailTable>? orderBy,
    _is.OrderByListBuilder<HiddenDetailTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HiddenDetail>(
      where: where?.call(HiddenDetail.t),
      orderBy: orderBy?.call(HiddenDetail.t),
      orderByList: orderByList?.call(HiddenDetail.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HiddenDetail] matching the given query parameters.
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
  Future<HiddenDetail?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HiddenDetailTable>? where,
    int? offset,
    _is.OrderByBuilder<HiddenDetailTable>? orderBy,
    _is.OrderByListBuilder<HiddenDetailTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HiddenDetail>(
      where: where?.call(HiddenDetail.t),
      orderBy: orderBy?.call(HiddenDetail.t),
      orderByList: orderByList?.call(HiddenDetail.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HiddenDetail] by its [id] or null if no such row exists.
  Future<HiddenDetail?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HiddenDetail>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HiddenDetail]s in the list and returns the inserted rows.
  ///
  /// The returned [HiddenDetail]s will have their `id` fields set.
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
  Future<List<HiddenDetail>> insert(
    _is.DatabaseSession session,
    List<HiddenDetail> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HiddenDetail>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HiddenDetail] and returns the inserted row.
  ///
  /// The returned [HiddenDetail] will have its `id` field set.
  Future<HiddenDetail> insertRow(
    _is.DatabaseSession session,
    HiddenDetail row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HiddenDetail>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HiddenDetail]s in the list and returns the resulting rows.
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
  /// The returned [HiddenDetail]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HiddenDetail>> upsert(
    _is.DatabaseSession session,
    List<HiddenDetail> rows, {
    required _is.ColumnSelections<HiddenDetailTable> conflictColumns,
    _is.ColumnSelections<HiddenDetailTable>? updateColumns,
    _is.WhereExpressionBuilder<HiddenDetailTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HiddenDetail>(
      rows,
      conflictColumns: conflictColumns(HiddenDetail.t),
      updateColumns: updateColumns?.call(HiddenDetail.t),
      updateWhere: updateWhere?.call(HiddenDetail.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HiddenDetail] and returns the resulting row.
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
  /// The returned [HiddenDetail] will have its `id` field set.
  Future<HiddenDetail?> upsertRow(
    _is.DatabaseSession session,
    HiddenDetail row, {
    required _is.ColumnSelections<HiddenDetailTable> conflictColumns,
    _is.ColumnSelections<HiddenDetailTable>? updateColumns,
    _is.WhereExpressionBuilder<HiddenDetailTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HiddenDetail>(
      row,
      conflictColumns: conflictColumns(HiddenDetail.t),
      updateColumns: updateColumns?.call(HiddenDetail.t),
      updateWhere: updateWhere?.call(HiddenDetail.t),
      transaction: transaction,
    );
  }

  /// Updates all [HiddenDetail]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HiddenDetail>> update(
    _is.DatabaseSession session,
    List<HiddenDetail> rows, {
    _is.ColumnSelections<HiddenDetailTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HiddenDetail>(
      rows,
      columns: columns?.call(HiddenDetail.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HiddenDetail]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HiddenDetail> updateRow(
    _is.DatabaseSession session,
    HiddenDetail row, {
    _is.ColumnSelections<HiddenDetailTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HiddenDetail>(
      row,
      columns: columns?.call(HiddenDetail.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HiddenDetail] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HiddenDetail?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HiddenDetailUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HiddenDetail>(
      id,
      columnValues: columnValues(HiddenDetail.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HiddenDetail]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HiddenDetail>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HiddenDetailUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HiddenDetailTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HiddenDetailTable>? orderBy,
    _is.OrderByListBuilder<HiddenDetailTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HiddenDetail>(
      columnValues: columnValues(HiddenDetail.t.updateTable),
      where: where(HiddenDetail.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HiddenDetail.t),
      orderByList: orderByList?.call(HiddenDetail.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HiddenDetail]s in the list and returns the deleted rows.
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
  Future<List<HiddenDetail>> delete(
    _is.DatabaseSession session,
    List<HiddenDetail> rows, {
    _is.OrderByBuilder<HiddenDetailTable>? orderBy,
    _is.OrderByListBuilder<HiddenDetailTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HiddenDetail>(
      rows,
      orderBy: orderBy?.call(HiddenDetail.t),
      orderByList: orderByList?.call(HiddenDetail.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HiddenDetail].
  Future<HiddenDetail> deleteRow(
    _is.DatabaseSession session,
    HiddenDetail row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HiddenDetail>(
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
  Future<List<HiddenDetail>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HiddenDetailTable> where,
    _is.OrderByBuilder<HiddenDetailTable>? orderBy,
    _is.OrderByListBuilder<HiddenDetailTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HiddenDetail>(
      where: where(HiddenDetail.t),
      orderBy: orderBy?.call(HiddenDetail.t),
      orderByList: orderByList?.call(HiddenDetail.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HiddenDetailTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HiddenDetail>(
      where: where?.call(HiddenDetail.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HiddenDetail] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HiddenDetailTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HiddenDetail>(
      where: where(HiddenDetail.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
