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

abstract class GuideCache
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GuideCache._({
    this.id,
    required this.cacheKey,
    required this.responseJson,
    DateTime? createdAt,
    required this.expiresAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GuideCache({
    int? id,
    required String cacheKey,
    required String responseJson,
    DateTime? createdAt,
    required DateTime expiresAt,
  }) = _GuideCacheImpl;

  factory GuideCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuideCache(
      id: jsonSerialization['id'] as int?,
      cacheKey: jsonSerialization['cacheKey'] as String,
      responseJson: jsonSerialization['responseJson'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  static final t = GuideCacheTable();

  static const db = GuideCacheRepository._();

  @override
  int? id;

  String cacheKey;

  String responseJson;

  DateTime createdAt;

  DateTime expiresAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GuideCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GuideCache copyWith({
    int? id,
    String? cacheKey,
    String? responseJson,
    DateTime? createdAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuideCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'responseJson': responseJson,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuideCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'responseJson': responseJson,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  static GuideCacheInclude include() {
    return GuideCacheInclude._();
  }

  static GuideCacheIncludeList includeList({
    _is.WhereExpressionBuilder<GuideCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideCacheTable>? orderBy,
    _is.OrderByListBuilder<GuideCacheTable>? orderByList,
    GuideCacheInclude? include,
  }) {
    return GuideCacheIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuideCache.t),
      orderByList: orderByList?.call(GuideCache.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuideCacheImpl extends GuideCache {
  _GuideCacheImpl({
    int? id,
    required String cacheKey,
    required String responseJson,
    DateTime? createdAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         cacheKey: cacheKey,
         responseJson: responseJson,
         createdAt: createdAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [GuideCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GuideCache copyWith({
    Object? id = _Undefined,
    String? cacheKey,
    String? responseJson,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) {
    return GuideCache(
      id: id is int? ? id : this.id,
      cacheKey: cacheKey ?? this.cacheKey,
      responseJson: responseJson ?? this.responseJson,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}

class GuideCacheUpdateTable extends _is.UpdateTable<GuideCacheTable> {
  GuideCacheUpdateTable(super.table);

  _is.ColumnValue<String, String> cacheKey(String value) => _is.ColumnValue(
    table.cacheKey,
    value,
  );

  _is.ColumnValue<String, String> responseJson(String value) => _is.ColumnValue(
    table.responseJson,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );
}

class GuideCacheTable extends _is.Table<int?> {
  GuideCacheTable({super.tableRelation}) : super(tableName: 'guide_cache') {
    updateTable = GuideCacheUpdateTable(this);
    cacheKey = _is.ColumnString(
      'cacheKey',
      this,
    );
    responseJson = _is.ColumnString(
      'responseJson',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
  }

  late final GuideCacheUpdateTable updateTable;

  late final _is.ColumnString cacheKey;

  late final _is.ColumnString responseJson;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime expiresAt;

  @override
  List<_is.Column> get columns => [
    id,
    cacheKey,
    responseJson,
    createdAt,
    expiresAt,
  ];
}

class GuideCacheInclude extends _is.IncludeObject {
  GuideCacheInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GuideCache.t;
}

class GuideCacheIncludeList extends _is.IncludeList {
  GuideCacheIncludeList._({
    _is.WhereExpressionBuilder<GuideCacheTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GuideCache.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GuideCache.t;
}

class GuideCacheRepository {
  const GuideCacheRepository._();

  /// Returns a list of [GuideCache]s matching the given query parameters.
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
  Future<List<GuideCache>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideCacheTable>? orderBy,
    _is.OrderByListBuilder<GuideCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GuideCache>(
      where: where?.call(GuideCache.t),
      orderBy: orderBy?.call(GuideCache.t),
      orderByList: orderByList?.call(GuideCache.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GuideCache]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GuideCache.t`.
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
  _ida.Stream<List<GuideCache>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideCacheTable>? orderBy,
    _is.OrderByListBuilder<GuideCacheTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GuideCache>(
      where: where?.call(GuideCache.t),
      orderBy: orderBy?.call(GuideCache.t),
      orderByList: orderByList?.call(GuideCache.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GuideCache] matching the given query parameters.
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
  Future<GuideCache?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideCacheTable>? where,
    int? offset,
    _is.OrderByBuilder<GuideCacheTable>? orderBy,
    _is.OrderByListBuilder<GuideCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GuideCache>(
      where: where?.call(GuideCache.t),
      orderBy: orderBy?.call(GuideCache.t),
      orderByList: orderByList?.call(GuideCache.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GuideCache] by its [id] or null if no such row exists.
  Future<GuideCache?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GuideCache>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GuideCache]s in the list and returns the inserted rows.
  ///
  /// The returned [GuideCache]s will have their `id` fields set.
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
  Future<List<GuideCache>> insert(
    _is.DatabaseSession session,
    List<GuideCache> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GuideCache>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GuideCache] and returns the inserted row.
  ///
  /// The returned [GuideCache] will have its `id` field set.
  Future<GuideCache> insertRow(
    _is.DatabaseSession session,
    GuideCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GuideCache>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GuideCache]s in the list and returns the resulting rows.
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
  /// The returned [GuideCache]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuideCache>> upsert(
    _is.DatabaseSession session,
    List<GuideCache> rows, {
    required _is.ColumnSelections<GuideCacheTable> conflictColumns,
    _is.ColumnSelections<GuideCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<GuideCacheTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GuideCache>(
      rows,
      conflictColumns: conflictColumns(GuideCache.t),
      updateColumns: updateColumns?.call(GuideCache.t),
      updateWhere: updateWhere?.call(GuideCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GuideCache] and returns the resulting row.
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
  /// The returned [GuideCache] will have its `id` field set.
  Future<GuideCache?> upsertRow(
    _is.DatabaseSession session,
    GuideCache row, {
    required _is.ColumnSelections<GuideCacheTable> conflictColumns,
    _is.ColumnSelections<GuideCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<GuideCacheTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GuideCache>(
      row,
      conflictColumns: conflictColumns(GuideCache.t),
      updateColumns: updateColumns?.call(GuideCache.t),
      updateWhere: updateWhere?.call(GuideCache.t),
      transaction: transaction,
    );
  }

  /// Updates all [GuideCache]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuideCache>> update(
    _is.DatabaseSession session,
    List<GuideCache> rows, {
    _is.ColumnSelections<GuideCacheTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GuideCache>(
      rows,
      columns: columns?.call(GuideCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GuideCache]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GuideCache> updateRow(
    _is.DatabaseSession session,
    GuideCache row, {
    _is.ColumnSelections<GuideCacheTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GuideCache>(
      row,
      columns: columns?.call(GuideCache.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GuideCache] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GuideCache?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GuideCacheUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GuideCache>(
      id,
      columnValues: columnValues(GuideCache.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GuideCache]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuideCache>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GuideCacheUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GuideCacheTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideCacheTable>? orderBy,
    _is.OrderByListBuilder<GuideCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GuideCache>(
      columnValues: columnValues(GuideCache.t.updateTable),
      where: where(GuideCache.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuideCache.t),
      orderByList: orderByList?.call(GuideCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GuideCache]s in the list and returns the deleted rows.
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
  Future<List<GuideCache>> delete(
    _is.DatabaseSession session,
    List<GuideCache> rows, {
    _is.OrderByBuilder<GuideCacheTable>? orderBy,
    _is.OrderByListBuilder<GuideCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GuideCache>(
      rows,
      orderBy: orderBy?.call(GuideCache.t),
      orderByList: orderByList?.call(GuideCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GuideCache].
  Future<GuideCache> deleteRow(
    _is.DatabaseSession session,
    GuideCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GuideCache>(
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
  Future<List<GuideCache>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuideCacheTable> where,
    _is.OrderByBuilder<GuideCacheTable>? orderBy,
    _is.OrderByListBuilder<GuideCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GuideCache>(
      where: where(GuideCache.t),
      orderBy: orderBy?.call(GuideCache.t),
      orderByList: orderByList?.call(GuideCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideCacheTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GuideCache>(
      where: where?.call(GuideCache.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GuideCache] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuideCacheTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GuideCache>(
      where: where(GuideCache.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
