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

abstract class UserProgress
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserProgress._({
    this.id,
    required this.ownerUserId,
    required this.journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) : currentStopOrder = currentStopOrder ?? 1,
       completedStopIdsCsv = completedStopIdsCsv ?? '',
       isPaused = isPaused ?? false,
       startedAt = startedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProgress({
    int? id,
    required String ownerUserId,
    required int journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) = _UserProgressImpl;

  factory UserProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProgress(
      id: jsonSerialization['id'] as int?,
      ownerUserId: jsonSerialization['ownerUserId'] as String,
      journeyId: jsonSerialization['journeyId'] as int,
      currentStopOrder: jsonSerialization['currentStopOrder'] as int?,
      completedStopIdsCsv: jsonSerialization['completedStopIdsCsv'] as String?,
      isPaused: jsonSerialization['isPaused'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPaused']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = UserProgressTable();

  static const db = UserProgressRepository._();

  @override
  int? id;

  String ownerUserId;

  int journeyId;

  int currentStopOrder;

  String completedStopIdsCsv;

  bool isPaused;

  DateTime startedAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserProgress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserProgress copyWith({
    int? id,
    String? ownerUserId,
    int? journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProgress',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'journeyId': journeyId,
      'currentStopOrder': currentStopOrder,
      'completedStopIdsCsv': completedStopIdsCsv,
      'isPaused': isPaused,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProgress',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'journeyId': journeyId,
      'currentStopOrder': currentStopOrder,
      'completedStopIdsCsv': completedStopIdsCsv,
      'isPaused': isPaused,
      'startedAt': startedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static UserProgressInclude include() {
    return UserProgressInclude._();
  }

  static UserProgressIncludeList includeList({
    _is.WhereExpressionBuilder<UserProgressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProgressTable>? orderBy,
    _is.OrderByListBuilder<UserProgressTable>? orderByList,
    UserProgressInclude? include,
  }) {
    return UserProgressIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProgress.t),
      orderByList: orderByList?.call(UserProgress.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProgressImpl extends UserProgress {
  _UserProgressImpl({
    int? id,
    required String ownerUserId,
    required int journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         ownerUserId: ownerUserId,
         journeyId: journeyId,
         currentStopOrder: currentStopOrder,
         completedStopIdsCsv: completedStopIdsCsv,
         isPaused: isPaused,
         startedAt: startedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProgress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserProgress copyWith({
    Object? id = _Undefined,
    String? ownerUserId,
    int? journeyId,
    int? currentStopOrder,
    String? completedStopIdsCsv,
    bool? isPaused,
    DateTime? startedAt,
    DateTime? updatedAt,
  }) {
    return UserProgress(
      id: id is int? ? id : this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      journeyId: journeyId ?? this.journeyId,
      currentStopOrder: currentStopOrder ?? this.currentStopOrder,
      completedStopIdsCsv: completedStopIdsCsv ?? this.completedStopIdsCsv,
      isPaused: isPaused ?? this.isPaused,
      startedAt: startedAt ?? this.startedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UserProgressUpdateTable extends _is.UpdateTable<UserProgressTable> {
  UserProgressUpdateTable(super.table);

  _is.ColumnValue<String, String> ownerUserId(String value) => _is.ColumnValue(
    table.ownerUserId,
    value,
  );

  _is.ColumnValue<int, int> journeyId(int value) => _is.ColumnValue(
    table.journeyId,
    value,
  );

  _is.ColumnValue<int, int> currentStopOrder(int value) => _is.ColumnValue(
    table.currentStopOrder,
    value,
  );

  _is.ColumnValue<String, String> completedStopIdsCsv(String value) =>
      _is.ColumnValue(
        table.completedStopIdsCsv,
        value,
      );

  _is.ColumnValue<bool, bool> isPaused(bool value) => _is.ColumnValue(
    table.isPaused,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class UserProgressTable extends _is.Table<int?> {
  UserProgressTable({super.tableRelation}) : super(tableName: 'user_progress') {
    updateTable = UserProgressUpdateTable(this);
    ownerUserId = _is.ColumnString(
      'ownerUserId',
      this,
    );
    journeyId = _is.ColumnInt(
      'journeyId',
      this,
    );
    currentStopOrder = _is.ColumnInt(
      'currentStopOrder',
      this,
      hasDefault: true,
    );
    completedStopIdsCsv = _is.ColumnString(
      'completedStopIdsCsv',
      this,
      hasDefault: true,
    );
    isPaused = _is.ColumnBool(
      'isPaused',
      this,
      hasDefault: true,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserProgressUpdateTable updateTable;

  late final _is.ColumnString ownerUserId;

  late final _is.ColumnInt journeyId;

  late final _is.ColumnInt currentStopOrder;

  late final _is.ColumnString completedStopIdsCsv;

  late final _is.ColumnBool isPaused;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerUserId,
    journeyId,
    currentStopOrder,
    completedStopIdsCsv,
    isPaused,
    startedAt,
    updatedAt,
  ];
}

class UserProgressInclude extends _is.IncludeObject {
  UserProgressInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserProgress.t;
}

class UserProgressIncludeList extends _is.IncludeList {
  UserProgressIncludeList._({
    _is.WhereExpressionBuilder<UserProgressTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserProgress.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserProgress.t;
}

class UserProgressRepository {
  const UserProgressRepository._();

  /// Returns a list of [UserProgress]s matching the given query parameters.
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
  Future<List<UserProgress>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProgressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProgressTable>? orderBy,
    _is.OrderByListBuilder<UserProgressTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserProgress>(
      where: where?.call(UserProgress.t),
      orderBy: orderBy?.call(UserProgress.t),
      orderByList: orderByList?.call(UserProgress.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserProgress]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserProgress.t`.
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
  _ida.Stream<List<UserProgress>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProgressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProgressTable>? orderBy,
    _is.OrderByListBuilder<UserProgressTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserProgress>(
      where: where?.call(UserProgress.t),
      orderBy: orderBy?.call(UserProgress.t),
      orderByList: orderByList?.call(UserProgress.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserProgress] matching the given query parameters.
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
  Future<UserProgress?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProgressTable>? where,
    int? offset,
    _is.OrderByBuilder<UserProgressTable>? orderBy,
    _is.OrderByListBuilder<UserProgressTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserProgress>(
      where: where?.call(UserProgress.t),
      orderBy: orderBy?.call(UserProgress.t),
      orderByList: orderByList?.call(UserProgress.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserProgress] by its [id] or null if no such row exists.
  Future<UserProgress?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserProgress>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserProgress]s in the list and returns the inserted rows.
  ///
  /// The returned [UserProgress]s will have their `id` fields set.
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
  Future<List<UserProgress>> insert(
    _is.DatabaseSession session,
    List<UserProgress> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserProgress>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserProgress] and returns the inserted row.
  ///
  /// The returned [UserProgress] will have its `id` field set.
  Future<UserProgress> insertRow(
    _is.DatabaseSession session,
    UserProgress row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserProgress>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserProgress]s in the list and returns the resulting rows.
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
  /// The returned [UserProgress]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProgress>> upsert(
    _is.DatabaseSession session,
    List<UserProgress> rows, {
    required _is.ColumnSelections<UserProgressTable> conflictColumns,
    _is.ColumnSelections<UserProgressTable>? updateColumns,
    _is.WhereExpressionBuilder<UserProgressTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserProgress>(
      rows,
      conflictColumns: conflictColumns(UserProgress.t),
      updateColumns: updateColumns?.call(UserProgress.t),
      updateWhere: updateWhere?.call(UserProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserProgress] and returns the resulting row.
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
  /// The returned [UserProgress] will have its `id` field set.
  Future<UserProgress?> upsertRow(
    _is.DatabaseSession session,
    UserProgress row, {
    required _is.ColumnSelections<UserProgressTable> conflictColumns,
    _is.ColumnSelections<UserProgressTable>? updateColumns,
    _is.WhereExpressionBuilder<UserProgressTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserProgress>(
      row,
      conflictColumns: conflictColumns(UserProgress.t),
      updateColumns: updateColumns?.call(UserProgress.t),
      updateWhere: updateWhere?.call(UserProgress.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserProgress]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProgress>> update(
    _is.DatabaseSession session,
    List<UserProgress> rows, {
    _is.ColumnSelections<UserProgressTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserProgress>(
      rows,
      columns: columns?.call(UserProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserProgress]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserProgress> updateRow(
    _is.DatabaseSession session,
    UserProgress row, {
    _is.ColumnSelections<UserProgressTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserProgress>(
      row,
      columns: columns?.call(UserProgress.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserProgress] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserProgress?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserProgressUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserProgress>(
      id,
      columnValues: columnValues(UserProgress.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserProgress]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProgress>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserProgressUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserProgressTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProgressTable>? orderBy,
    _is.OrderByListBuilder<UserProgressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserProgress>(
      columnValues: columnValues(UserProgress.t.updateTable),
      where: where(UserProgress.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProgress.t),
      orderByList: orderByList?.call(UserProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserProgress]s in the list and returns the deleted rows.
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
  Future<List<UserProgress>> delete(
    _is.DatabaseSession session,
    List<UserProgress> rows, {
    _is.OrderByBuilder<UserProgressTable>? orderBy,
    _is.OrderByListBuilder<UserProgressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserProgress>(
      rows,
      orderBy: orderBy?.call(UserProgress.t),
      orderByList: orderByList?.call(UserProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserProgress].
  Future<UserProgress> deleteRow(
    _is.DatabaseSession session,
    UserProgress row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserProgress>(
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
  Future<List<UserProgress>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserProgressTable> where,
    _is.OrderByBuilder<UserProgressTable>? orderBy,
    _is.OrderByListBuilder<UserProgressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserProgress>(
      where: where(UserProgress.t),
      orderBy: orderBy?.call(UserProgress.t),
      orderByList: orderByList?.call(UserProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProgressTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserProgress>(
      where: where?.call(UserProgress.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserProgress] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserProgressTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserProgress>(
      where: where(UserProgress.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
