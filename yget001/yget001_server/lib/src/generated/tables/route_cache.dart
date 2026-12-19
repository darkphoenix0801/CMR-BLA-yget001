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

abstract class RouteCache
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RouteCache._({
    this.id,
    required this.cacheKey,
    required this.routeJson,
    DateTime? fetchedAt,
    required this.expiresAt,
  }) : fetchedAt = fetchedAt ?? DateTime.now();

  factory RouteCache({
    int? id,
    required String cacheKey,
    required String routeJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) = _RouteCacheImpl;

  factory RouteCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteCache(
      id: jsonSerialization['id'] as int?,
      cacheKey: jsonSerialization['cacheKey'] as String,
      routeJson: jsonSerialization['routeJson'] as String,
      fetchedAt: jsonSerialization['fetchedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['fetchedAt']),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  static final t = RouteCacheTable();

  static const db = RouteCacheRepository._();

  @override
  int? id;

  String cacheKey;

  String routeJson;

  DateTime fetchedAt;

  DateTime expiresAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RouteCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RouteCache copyWith({
    int? id,
    String? cacheKey,
    String? routeJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'routeJson': routeJson,
      'fetchedAt': fetchedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'routeJson': routeJson,
      'fetchedAt': fetchedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  static RouteCacheInclude include() {
    return RouteCacheInclude._();
  }

  static RouteCacheIncludeList includeList({
    _is.WhereExpressionBuilder<RouteCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteCacheTable>? orderBy,
    _is.OrderByListBuilder<RouteCacheTable>? orderByList,
    RouteCacheInclude? include,
  }) {
    return RouteCacheIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RouteCache.t),
      orderByList: orderByList?.call(RouteCache.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RouteCacheImpl extends RouteCache {
  _RouteCacheImpl({
    int? id,
    required String cacheKey,
    required String routeJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         cacheKey: cacheKey,
         routeJson: routeJson,
         fetchedAt: fetchedAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [RouteCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RouteCache copyWith({
    Object? id = _Undefined,
    String? cacheKey,
    String? routeJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  }) {
    return RouteCache(
      id: id is int? ? id : this.id,
      cacheKey: cacheKey ?? this.cacheKey,
      routeJson: routeJson ?? this.routeJson,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}

class RouteCacheUpdateTable extends _is.UpdateTable<RouteCacheTable> {
  RouteCacheUpdateTable(super.table);

  _is.ColumnValue<String, String> cacheKey(String value) => _is.ColumnValue(
    table.cacheKey,
    value,
  );

  _is.ColumnValue<String, String> routeJson(String value) => _is.ColumnValue(
    table.routeJson,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> fetchedAt(DateTime value) =>
      _is.ColumnValue(
        table.fetchedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );
}

class RouteCacheTable extends _is.Table<int?> {
  RouteCacheTable({super.tableRelation}) : super(tableName: 'route_cache') {
    updateTable = RouteCacheUpdateTable(this);
    cacheKey = _is.ColumnString(
      'cacheKey',
      this,
    );
    routeJson = _is.ColumnString(
      'routeJson',
      this,
    );
    fetchedAt = _is.ColumnDateTime(
      'fetchedAt',
      this,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
  }

  late final RouteCacheUpdateTable updateTable;

  late final _is.ColumnString cacheKey;

  late final _is.ColumnString routeJson;

  late final _is.ColumnDateTime fetchedAt;

  late final _is.ColumnDateTime expiresAt;

  @override
  List<_is.Column> get columns => [
    id,
    cacheKey,
    routeJson,
    fetchedAt,
    expiresAt,
  ];
}

class RouteCacheInclude extends _is.IncludeObject {
  RouteCacheInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RouteCache.t;
}

class RouteCacheIncludeList extends _is.IncludeList {
  RouteCacheIncludeList._({
    _is.WhereExpressionBuilder<RouteCacheTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RouteCache.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RouteCache.t;
}

class RouteCacheRepository {
  const RouteCacheRepository._();

  /// Returns a list of [RouteCache]s matching the given query parameters.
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
  Future<List<RouteCache>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteCacheTable>? orderBy,
    _is.OrderByListBuilder<RouteCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RouteCache>(
      where: where?.call(RouteCache.t),
      orderBy: orderBy?.call(RouteCache.t),
      orderByList: orderByList?.call(RouteCache.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RouteCache]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RouteCache.t`.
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
  _ida.Stream<List<RouteCache>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteCacheTable>? orderBy,
    _is.OrderByListBuilder<RouteCacheTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RouteCache>(
      where: where?.call(RouteCache.t),
      orderBy: orderBy?.call(RouteCache.t),
      orderByList: orderByList?.call(RouteCache.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RouteCache] matching the given query parameters.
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
  Future<RouteCache?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteCacheTable>? where,
    int? offset,
    _is.OrderByBuilder<RouteCacheTable>? orderBy,
    _is.OrderByListBuilder<RouteCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RouteCache>(
      where: where?.call(RouteCache.t),
      orderBy: orderBy?.call(RouteCache.t),
      orderByList: orderByList?.call(RouteCache.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RouteCache] by its [id] or null if no such row exists.
  Future<RouteCache?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RouteCache>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RouteCache]s in the list and returns the inserted rows.
  ///
  /// The returned [RouteCache]s will have their `id` fields set.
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
  Future<List<RouteCache>> insert(
    _is.DatabaseSession session,
    List<RouteCache> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RouteCache>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RouteCache] and returns the inserted row.
  ///
  /// The returned [RouteCache] will have its `id` field set.
  Future<RouteCache> insertRow(
    _is.DatabaseSession session,
    RouteCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RouteCache>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RouteCache]s in the list and returns the resulting rows.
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
  /// The returned [RouteCache]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RouteCache>> upsert(
    _is.DatabaseSession session,
    List<RouteCache> rows, {
    required _is.ColumnSelections<RouteCacheTable> conflictColumns,
    _is.ColumnSelections<RouteCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<RouteCacheTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RouteCache>(
      rows,
      conflictColumns: conflictColumns(RouteCache.t),
      updateColumns: updateColumns?.call(RouteCache.t),
      updateWhere: updateWhere?.call(RouteCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RouteCache] and returns the resulting row.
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
  /// The returned [RouteCache] will have its `id` field set.
  Future<RouteCache?> upsertRow(
    _is.DatabaseSession session,
    RouteCache row, {
    required _is.ColumnSelections<RouteCacheTable> conflictColumns,
    _is.ColumnSelections<RouteCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<RouteCacheTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RouteCache>(
      row,
      conflictColumns: conflictColumns(RouteCache.t),
      updateColumns: updateColumns?.call(RouteCache.t),
      updateWhere: updateWhere?.call(RouteCache.t),
      transaction: transaction,
    );
  }

  /// Updates all [RouteCache]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RouteCache>> update(
    _is.DatabaseSession session,
    List<RouteCache> rows, {
    _is.ColumnSelections<RouteCacheTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RouteCache>(
      rows,
      columns: columns?.call(RouteCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RouteCache]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RouteCache> updateRow(
    _is.DatabaseSession session,
    RouteCache row, {
    _is.ColumnSelections<RouteCacheTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RouteCache>(
      row,
      columns: columns?.call(RouteCache.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RouteCache] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RouteCache?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RouteCacheUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RouteCache>(
      id,
      columnValues: columnValues(RouteCache.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RouteCache]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RouteCache>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RouteCacheUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RouteCacheTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteCacheTable>? orderBy,
    _is.OrderByListBuilder<RouteCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RouteCache>(
      columnValues: columnValues(RouteCache.t.updateTable),
      where: where(RouteCache.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RouteCache.t),
      orderByList: orderByList?.call(RouteCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RouteCache]s in the list and returns the deleted rows.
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
  Future<List<RouteCache>> delete(
    _is.DatabaseSession session,
    List<RouteCache> rows, {
    _is.OrderByBuilder<RouteCacheTable>? orderBy,
    _is.OrderByListBuilder<RouteCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RouteCache>(
      rows,
      orderBy: orderBy?.call(RouteCache.t),
      orderByList: orderByList?.call(RouteCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RouteCache].
  Future<RouteCache> deleteRow(
    _is.DatabaseSession session,
    RouteCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RouteCache>(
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
  Future<List<RouteCache>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RouteCacheTable> where,
    _is.OrderByBuilder<RouteCacheTable>? orderBy,
    _is.OrderByListBuilder<RouteCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RouteCache>(
      where: where(RouteCache.t),
      orderBy: orderBy?.call(RouteCache.t),
      orderByList: orderByList?.call(RouteCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteCacheTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RouteCache>(
      where: where?.call(RouteCache.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RouteCache] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RouteCacheTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RouteCache>(
      where: where(RouteCache.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
