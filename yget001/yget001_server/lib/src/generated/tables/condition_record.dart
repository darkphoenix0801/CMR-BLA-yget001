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
import '../enums/condition_status.dart' as _ikfvgfe9;

abstract class ConditionRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ConditionRecord._({
    this.id,
    required this.placeId,
    _ikfvgfe9.ConditionStatus? status,
    required this.summary,
    required this.sourceName,
    required this.sourceUrl,
    required this.assessedDate,
    required this.assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) : status = status ?? _ikfvgfe9.ConditionStatus.unknown,
       isCurrent = isCurrent ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory ConditionRecord({
    int? id,
    required int placeId,
    _ikfvgfe9.ConditionStatus? status,
    required String summary,
    required String sourceName,
    required String sourceUrl,
    required String assessedDate,
    required String assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) = _ConditionRecordImpl;

  factory ConditionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConditionRecord(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _ikfvgfe9.ConditionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      summary: jsonSerialization['summary'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      assessedDate: jsonSerialization['assessedDate'] as String,
      assessedBy: jsonSerialization['assessedBy'] as String,
      isCurrent: jsonSerialization['isCurrent'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCurrent']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ConditionRecordTable();

  static const db = ConditionRecordRepository._();

  @override
  int? id;

  int placeId;

  _ikfvgfe9.ConditionStatus status;

  String summary;

  String sourceName;

  String sourceUrl;

  String assessedDate;

  String assessedBy;

  bool isCurrent;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ConditionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConditionRecord copyWith({
    int? id,
    int? placeId,
    _ikfvgfe9.ConditionStatus? status,
    String? summary,
    String? sourceName,
    String? sourceUrl,
    String? assessedDate,
    String? assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConditionRecord',
      if (id != null) 'id': id,
      'placeId': placeId,
      'status': status.toJson(),
      'summary': summary,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'assessedDate': assessedDate,
      'assessedBy': assessedBy,
      'isCurrent': isCurrent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConditionRecord',
      if (id != null) 'id': id,
      'placeId': placeId,
      'status': status.toJson(),
      'summary': summary,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'assessedDate': assessedDate,
      'assessedBy': assessedBy,
      'isCurrent': isCurrent,
      'createdAt': createdAt.toJson(),
    };
  }

  static ConditionRecordInclude include() {
    return ConditionRecordInclude._();
  }

  static ConditionRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ConditionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConditionRecordTable>? orderBy,
    _is.OrderByListBuilder<ConditionRecordTable>? orderByList,
    ConditionRecordInclude? include,
  }) {
    return ConditionRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConditionRecord.t),
      orderByList: orderByList?.call(ConditionRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConditionRecordImpl extends ConditionRecord {
  _ConditionRecordImpl({
    int? id,
    required int placeId,
    _ikfvgfe9.ConditionStatus? status,
    required String summary,
    required String sourceName,
    required String sourceUrl,
    required String assessedDate,
    required String assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         status: status,
         summary: summary,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         assessedDate: assessedDate,
         assessedBy: assessedBy,
         isCurrent: isCurrent,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConditionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ConditionRecord copyWith({
    Object? id = _Undefined,
    int? placeId,
    _ikfvgfe9.ConditionStatus? status,
    String? summary,
    String? sourceName,
    String? sourceUrl,
    String? assessedDate,
    String? assessedBy,
    bool? isCurrent,
    DateTime? createdAt,
  }) {
    return ConditionRecord(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      status: status ?? this.status,
      summary: summary ?? this.summary,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      assessedDate: assessedDate ?? this.assessedDate,
      assessedBy: assessedBy ?? this.assessedBy,
      isCurrent: isCurrent ?? this.isCurrent,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ConditionRecordUpdateTable extends _is.UpdateTable<ConditionRecordTable> {
  ConditionRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<_ikfvgfe9.ConditionStatus, _ikfvgfe9.ConditionStatus> status(
    _ikfvgfe9.ConditionStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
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

  _is.ColumnValue<String, String> assessedDate(String value) => _is.ColumnValue(
    table.assessedDate,
    value,
  );

  _is.ColumnValue<String, String> assessedBy(String value) => _is.ColumnValue(
    table.assessedBy,
    value,
  );

  _is.ColumnValue<bool, bool> isCurrent(bool value) => _is.ColumnValue(
    table.isCurrent,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ConditionRecordTable extends _is.Table<int?> {
  ConditionRecordTable({super.tableRelation})
    : super(tableName: 'condition_record') {
    updateTable = ConditionRecordUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    summary = _is.ColumnString(
      'summary',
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
    assessedDate = _is.ColumnString(
      'assessedDate',
      this,
    );
    assessedBy = _is.ColumnString(
      'assessedBy',
      this,
    );
    isCurrent = _is.ColumnBool(
      'isCurrent',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ConditionRecordUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnEnum<_ikfvgfe9.ConditionStatus> status;

  late final _is.ColumnString summary;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnString assessedDate;

  late final _is.ColumnString assessedBy;

  late final _is.ColumnBool isCurrent;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    status,
    summary,
    sourceName,
    sourceUrl,
    assessedDate,
    assessedBy,
    isCurrent,
    createdAt,
  ];
}

class ConditionRecordInclude extends _is.IncludeObject {
  ConditionRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ConditionRecord.t;
}

class ConditionRecordIncludeList extends _is.IncludeList {
  ConditionRecordIncludeList._({
    _is.WhereExpressionBuilder<ConditionRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConditionRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ConditionRecord.t;
}

class ConditionRecordRepository {
  const ConditionRecordRepository._();

  /// Returns a list of [ConditionRecord]s matching the given query parameters.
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
  Future<List<ConditionRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConditionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConditionRecordTable>? orderBy,
    _is.OrderByListBuilder<ConditionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConditionRecord>(
      where: where?.call(ConditionRecord.t),
      orderBy: orderBy?.call(ConditionRecord.t),
      orderByList: orderByList?.call(ConditionRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConditionRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ConditionRecord.t`.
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
  _ida.Stream<List<ConditionRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConditionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConditionRecordTable>? orderBy,
    _is.OrderByListBuilder<ConditionRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConditionRecord>(
      where: where?.call(ConditionRecord.t),
      orderBy: orderBy?.call(ConditionRecord.t),
      orderByList: orderByList?.call(ConditionRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConditionRecord] matching the given query parameters.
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
  Future<ConditionRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConditionRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ConditionRecordTable>? orderBy,
    _is.OrderByListBuilder<ConditionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConditionRecord>(
      where: where?.call(ConditionRecord.t),
      orderBy: orderBy?.call(ConditionRecord.t),
      orderByList: orderByList?.call(ConditionRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConditionRecord] by its [id] or null if no such row exists.
  Future<ConditionRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConditionRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConditionRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ConditionRecord]s will have their `id` fields set.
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
  Future<List<ConditionRecord>> insert(
    _is.DatabaseSession session,
    List<ConditionRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConditionRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConditionRecord] and returns the inserted row.
  ///
  /// The returned [ConditionRecord] will have its `id` field set.
  Future<ConditionRecord> insertRow(
    _is.DatabaseSession session,
    ConditionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConditionRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConditionRecord]s in the list and returns the resulting rows.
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
  /// The returned [ConditionRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConditionRecord>> upsert(
    _is.DatabaseSession session,
    List<ConditionRecord> rows, {
    required _is.ColumnSelections<ConditionRecordTable> conflictColumns,
    _is.ColumnSelections<ConditionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ConditionRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConditionRecord>(
      rows,
      conflictColumns: conflictColumns(ConditionRecord.t),
      updateColumns: updateColumns?.call(ConditionRecord.t),
      updateWhere: updateWhere?.call(ConditionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConditionRecord] and returns the resulting row.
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
  /// The returned [ConditionRecord] will have its `id` field set.
  Future<ConditionRecord?> upsertRow(
    _is.DatabaseSession session,
    ConditionRecord row, {
    required _is.ColumnSelections<ConditionRecordTable> conflictColumns,
    _is.ColumnSelections<ConditionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ConditionRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConditionRecord>(
      row,
      conflictColumns: conflictColumns(ConditionRecord.t),
      updateColumns: updateColumns?.call(ConditionRecord.t),
      updateWhere: updateWhere?.call(ConditionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConditionRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConditionRecord>> update(
    _is.DatabaseSession session,
    List<ConditionRecord> rows, {
    _is.ColumnSelections<ConditionRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConditionRecord>(
      rows,
      columns: columns?.call(ConditionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConditionRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConditionRecord> updateRow(
    _is.DatabaseSession session,
    ConditionRecord row, {
    _is.ColumnSelections<ConditionRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConditionRecord>(
      row,
      columns: columns?.call(ConditionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConditionRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConditionRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ConditionRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConditionRecord>(
      id,
      columnValues: columnValues(ConditionRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConditionRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConditionRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConditionRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ConditionRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConditionRecordTable>? orderBy,
    _is.OrderByListBuilder<ConditionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConditionRecord>(
      columnValues: columnValues(ConditionRecord.t.updateTable),
      where: where(ConditionRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConditionRecord.t),
      orderByList: orderByList?.call(ConditionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConditionRecord]s in the list and returns the deleted rows.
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
  Future<List<ConditionRecord>> delete(
    _is.DatabaseSession session,
    List<ConditionRecord> rows, {
    _is.OrderByBuilder<ConditionRecordTable>? orderBy,
    _is.OrderByListBuilder<ConditionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConditionRecord>(
      rows,
      orderBy: orderBy?.call(ConditionRecord.t),
      orderByList: orderByList?.call(ConditionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConditionRecord].
  Future<ConditionRecord> deleteRow(
    _is.DatabaseSession session,
    ConditionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConditionRecord>(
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
  Future<List<ConditionRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConditionRecordTable> where,
    _is.OrderByBuilder<ConditionRecordTable>? orderBy,
    _is.OrderByListBuilder<ConditionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConditionRecord>(
      where: where(ConditionRecord.t),
      orderBy: orderBy?.call(ConditionRecord.t),
      orderByList: orderByList?.call(ConditionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConditionRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConditionRecord>(
      where: where?.call(ConditionRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConditionRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConditionRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConditionRecord>(
      where: where(ConditionRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
