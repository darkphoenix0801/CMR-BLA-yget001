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

abstract class EmergencyCache
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  EmergencyCache._({
    this.id,
    required this.queryKey,
    required this.resultsJson,
    DateTime? fetchedAt,
    required this.expiresAt,
  }) : fetchedAt = fetchedAt ?? DateTime.now();

  factory EmergencyCache({
    int? id,
    required String queryKey,
    required String resultsJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) = _EmergencyCacheImpl;

  factory EmergencyCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return EmergencyCache(
      id: jsonSerialization['id'] as int?,
      queryKey: jsonSerialization['queryKey'] as String,
      resultsJson: jsonSerialization['resultsJson'] as String,
      fetchedAt: jsonSerialization['fetchedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['fetchedAt']),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  static final t = EmergencyCacheTable();

  static const db = EmergencyCacheRepository._();

  @override
  int? id;

  String queryKey;

  String resultsJson;

  DateTime fetchedAt;

  DateTime expiresAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EmergencyCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EmergencyCache copyWith({
    int? id,
    String? queryKey,
    String? resultsJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EmergencyCache',
      if (id != null) 'id': id,
      'queryKey': queryKey,
      'resultsJson': resultsJson,
      'fetchedAt': fetchedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EmergencyCache',
      if (id != null) 'id': id,
      'queryKey': queryKey,
      'resultsJson': resultsJson,
      'fetchedAt': fetchedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  static EmergencyCacheInclude include() {
    return EmergencyCacheInclude._();
  }

  static EmergencyCacheIncludeList includeList({
    _is.WhereExpressionBuilder<EmergencyCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EmergencyCacheTable>? orderBy,
    _is.OrderByListBuilder<EmergencyCacheTable>? orderByList,
    EmergencyCacheInclude? include,
  }) {
    return EmergencyCacheIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EmergencyCache.t),
      orderByList: orderByList?.call(EmergencyCache.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EmergencyCacheImpl extends EmergencyCache {
  _EmergencyCacheImpl({
    int? id,
    required String queryKey,
    required String resultsJson,
    DateTime? fetchedAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         queryKey: queryKey,
         resultsJson: resultsJson,
         fetchedAt: fetchedAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [EmergencyCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EmergencyCache copyWith({
    Object? id = _Undefined,
    String? queryKey,
    String? resultsJson,
    DateTime? fetchedAt,
    DateTime? expiresAt,
  }) {
    return EmergencyCache(
      id: id is int? ? id : this.id,
      queryKey: queryKey ?? this.queryKey,
      resultsJson: resultsJson ?? this.resultsJson,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}

class EmergencyCacheUpdateTable extends _is.UpdateTable<EmergencyCacheTable> {
  EmergencyCacheUpdateTable(super.table);

  _is.ColumnValue<String, String> queryKey(String value) => _is.ColumnValue(
    table.queryKey,
    value,
  );

  _is.ColumnValue<String, String> resultsJson(String value) => _is.ColumnValue(
    table.resultsJson,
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

class EmergencyCacheTable extends _is.Table<int?> {
  EmergencyCacheTable({super.tableRelation})
    : super(tableName: 'emergency_cache') {
    updateTable = EmergencyCacheUpdateTable(this);
    queryKey = _is.ColumnString(
      'queryKey',
      this,
    );
    resultsJson = _is.ColumnString(
      'resultsJson',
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

  late final EmergencyCacheUpdateTable updateTable;

  late final _is.ColumnString queryKey;

  late final _is.ColumnString resultsJson;

  late final _is.ColumnDateTime fetchedAt;

  late final _is.ColumnDateTime expiresAt;

  @override
  List<_is.Column> get columns => [
    id,
    queryKey,
    resultsJson,
    fetchedAt,
    expiresAt,
  ];
}

class EmergencyCacheInclude extends _is.IncludeObject {
  EmergencyCacheInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => EmergencyCache.t;
}

class EmergencyCacheIncludeList extends _is.IncludeList {
  EmergencyCacheIncludeList._({
    _is.WhereExpressionBuilder<EmergencyCacheTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EmergencyCache.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EmergencyCache.t;
}

class EmergencyCacheRepository {
  const EmergencyCacheRepository._();

  /// Returns a list of [EmergencyCache]s matching the given query parameters.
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
  Future<List<EmergencyCache>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EmergencyCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EmergencyCacheTable>? orderBy,
    _is.OrderByListBuilder<EmergencyCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EmergencyCache>(
      where: where?.call(EmergencyCache.t),
      orderBy: orderBy?.call(EmergencyCache.t),
      orderByList: orderByList?.call(EmergencyCache.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EmergencyCache]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EmergencyCache.t`.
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
  _ida.Stream<List<EmergencyCache>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EmergencyCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EmergencyCacheTable>? orderBy,
    _is.OrderByListBuilder<EmergencyCacheTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EmergencyCache>(
      where: where?.call(EmergencyCache.t),
      orderBy: orderBy?.call(EmergencyCache.t),
      orderByList: orderByList?.call(EmergencyCache.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EmergencyCache] matching the given query parameters.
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
  Future<EmergencyCache?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EmergencyCacheTable>? where,
    int? offset,
    _is.OrderByBuilder<EmergencyCacheTable>? orderBy,
    _is.OrderByListBuilder<EmergencyCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EmergencyCache>(
      where: where?.call(EmergencyCache.t),
      orderBy: orderBy?.call(EmergencyCache.t),
      orderByList: orderByList?.call(EmergencyCache.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EmergencyCache] by its [id] or null if no such row exists.
  Future<EmergencyCache?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EmergencyCache>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EmergencyCache]s in the list and returns the inserted rows.
  ///
  /// The returned [EmergencyCache]s will have their `id` fields set.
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
  Future<List<EmergencyCache>> insert(
    _is.DatabaseSession session,
    List<EmergencyCache> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EmergencyCache>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EmergencyCache] and returns the inserted row.
  ///
  /// The returned [EmergencyCache] will have its `id` field set.
  Future<EmergencyCache> insertRow(
    _is.DatabaseSession session,
    EmergencyCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EmergencyCache>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EmergencyCache]s in the list and returns the resulting rows.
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
  /// The returned [EmergencyCache]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EmergencyCache>> upsert(
    _is.DatabaseSession session,
    List<EmergencyCache> rows, {
    required _is.ColumnSelections<EmergencyCacheTable> conflictColumns,
    _is.ColumnSelections<EmergencyCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<EmergencyCacheTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EmergencyCache>(
      rows,
      conflictColumns: conflictColumns(EmergencyCache.t),
      updateColumns: updateColumns?.call(EmergencyCache.t),
      updateWhere: updateWhere?.call(EmergencyCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EmergencyCache] and returns the resulting row.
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
  /// The returned [EmergencyCache] will have its `id` field set.
  Future<EmergencyCache?> upsertRow(
    _is.DatabaseSession session,
    EmergencyCache row, {
    required _is.ColumnSelections<EmergencyCacheTable> conflictColumns,
    _is.ColumnSelections<EmergencyCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<EmergencyCacheTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EmergencyCache>(
      row,
      conflictColumns: conflictColumns(EmergencyCache.t),
      updateColumns: updateColumns?.call(EmergencyCache.t),
      updateWhere: updateWhere?.call(EmergencyCache.t),
      transaction: transaction,
    );
  }

  /// Updates all [EmergencyCache]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EmergencyCache>> update(
    _is.DatabaseSession session,
    List<EmergencyCache> rows, {
    _is.ColumnSelections<EmergencyCacheTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EmergencyCache>(
      rows,
      columns: columns?.call(EmergencyCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EmergencyCache]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EmergencyCache> updateRow(
    _is.DatabaseSession session,
    EmergencyCache row, {
    _is.ColumnSelections<EmergencyCacheTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EmergencyCache>(
      row,
      columns: columns?.call(EmergencyCache.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EmergencyCache] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EmergencyCache?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EmergencyCacheUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EmergencyCache>(
      id,
      columnValues: columnValues(EmergencyCache.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EmergencyCache]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EmergencyCache>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EmergencyCacheUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EmergencyCacheTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EmergencyCacheTable>? orderBy,
    _is.OrderByListBuilder<EmergencyCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EmergencyCache>(
      columnValues: columnValues(EmergencyCache.t.updateTable),
      where: where(EmergencyCache.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EmergencyCache.t),
      orderByList: orderByList?.call(EmergencyCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EmergencyCache]s in the list and returns the deleted rows.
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
  Future<List<EmergencyCache>> delete(
    _is.DatabaseSession session,
    List<EmergencyCache> rows, {
    _is.OrderByBuilder<EmergencyCacheTable>? orderBy,
    _is.OrderByListBuilder<EmergencyCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EmergencyCache>(
      rows,
      orderBy: orderBy?.call(EmergencyCache.t),
      orderByList: orderByList?.call(EmergencyCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EmergencyCache].
  Future<EmergencyCache> deleteRow(
    _is.DatabaseSession session,
    EmergencyCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EmergencyCache>(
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
  Future<List<EmergencyCache>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EmergencyCacheTable> where,
    _is.OrderByBuilder<EmergencyCacheTable>? orderBy,
    _is.OrderByListBuilder<EmergencyCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EmergencyCache>(
      where: where(EmergencyCache.t),
      orderBy: orderBy?.call(EmergencyCache.t),
      orderByList: orderByList?.call(EmergencyCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EmergencyCacheTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EmergencyCache>(
      where: where?.call(EmergencyCache.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EmergencyCache] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EmergencyCacheTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EmergencyCache>(
      where: where(EmergencyCache.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
