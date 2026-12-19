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

abstract class GuideFeedback
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GuideFeedback._({
    this.id,
    this.userId,
    required this.placeId,
    required this.question,
    required this.answerSnippet,
    required this.citedIdsCsv,
    required this.isHelpful,
    required this.modelVersion,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GuideFeedback({
    int? id,
    String? userId,
    required int placeId,
    required String question,
    required String answerSnippet,
    required String citedIdsCsv,
    required bool isHelpful,
    required String modelVersion,
    DateTime? createdAt,
  }) = _GuideFeedbackImpl;

  factory GuideFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuideFeedback(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String?,
      placeId: jsonSerialization['placeId'] as int,
      question: jsonSerialization['question'] as String,
      answerSnippet: jsonSerialization['answerSnippet'] as String,
      citedIdsCsv: jsonSerialization['citedIdsCsv'] as String,
      isHelpful: _is.BoolJsonExtension.fromJson(jsonSerialization['isHelpful']),
      modelVersion: jsonSerialization['modelVersion'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = GuideFeedbackTable();

  static const db = GuideFeedbackRepository._();

  @override
  int? id;

  String? userId;

  int placeId;

  String question;

  String answerSnippet;

  String citedIdsCsv;

  bool isHelpful;

  String modelVersion;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GuideFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GuideFeedback copyWith({
    int? id,
    String? userId,
    int? placeId,
    String? question,
    String? answerSnippet,
    String? citedIdsCsv,
    bool? isHelpful,
    String? modelVersion,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuideFeedback',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'placeId': placeId,
      'question': question,
      'answerSnippet': answerSnippet,
      'citedIdsCsv': citedIdsCsv,
      'isHelpful': isHelpful,
      'modelVersion': modelVersion,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuideFeedback',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'placeId': placeId,
      'question': question,
      'answerSnippet': answerSnippet,
      'citedIdsCsv': citedIdsCsv,
      'isHelpful': isHelpful,
      'modelVersion': modelVersion,
      'createdAt': createdAt.toJson(),
    };
  }

  static GuideFeedbackInclude include() {
    return GuideFeedbackInclude._();
  }

  static GuideFeedbackIncludeList includeList({
    _is.WhereExpressionBuilder<GuideFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideFeedbackTable>? orderBy,
    _is.OrderByListBuilder<GuideFeedbackTable>? orderByList,
    GuideFeedbackInclude? include,
  }) {
    return GuideFeedbackIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuideFeedback.t),
      orderByList: orderByList?.call(GuideFeedback.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuideFeedbackImpl extends GuideFeedback {
  _GuideFeedbackImpl({
    int? id,
    String? userId,
    required int placeId,
    required String question,
    required String answerSnippet,
    required String citedIdsCsv,
    required bool isHelpful,
    required String modelVersion,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         placeId: placeId,
         question: question,
         answerSnippet: answerSnippet,
         citedIdsCsv: citedIdsCsv,
         isHelpful: isHelpful,
         modelVersion: modelVersion,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GuideFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GuideFeedback copyWith({
    Object? id = _Undefined,
    Object? userId = _Undefined,
    int? placeId,
    String? question,
    String? answerSnippet,
    String? citedIdsCsv,
    bool? isHelpful,
    String? modelVersion,
    DateTime? createdAt,
  }) {
    return GuideFeedback(
      id: id is int? ? id : this.id,
      userId: userId is String? ? userId : this.userId,
      placeId: placeId ?? this.placeId,
      question: question ?? this.question,
      answerSnippet: answerSnippet ?? this.answerSnippet,
      citedIdsCsv: citedIdsCsv ?? this.citedIdsCsv,
      isHelpful: isHelpful ?? this.isHelpful,
      modelVersion: modelVersion ?? this.modelVersion,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class GuideFeedbackUpdateTable extends _is.UpdateTable<GuideFeedbackTable> {
  GuideFeedbackUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String? value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<String, String> question(String value) => _is.ColumnValue(
    table.question,
    value,
  );

  _is.ColumnValue<String, String> answerSnippet(String value) =>
      _is.ColumnValue(
        table.answerSnippet,
        value,
      );

  _is.ColumnValue<String, String> citedIdsCsv(String value) => _is.ColumnValue(
    table.citedIdsCsv,
    value,
  );

  _is.ColumnValue<bool, bool> isHelpful(bool value) => _is.ColumnValue(
    table.isHelpful,
    value,
  );

  _is.ColumnValue<String, String> modelVersion(String value) => _is.ColumnValue(
    table.modelVersion,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class GuideFeedbackTable extends _is.Table<int?> {
  GuideFeedbackTable({super.tableRelation})
    : super(tableName: 'guide_feedback') {
    updateTable = GuideFeedbackUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    question = _is.ColumnString(
      'question',
      this,
    );
    answerSnippet = _is.ColumnString(
      'answerSnippet',
      this,
    );
    citedIdsCsv = _is.ColumnString(
      'citedIdsCsv',
      this,
    );
    isHelpful = _is.ColumnBool(
      'isHelpful',
      this,
    );
    modelVersion = _is.ColumnString(
      'modelVersion',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final GuideFeedbackUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnInt placeId;

  late final _is.ColumnString question;

  late final _is.ColumnString answerSnippet;

  late final _is.ColumnString citedIdsCsv;

  late final _is.ColumnBool isHelpful;

  late final _is.ColumnString modelVersion;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    placeId,
    question,
    answerSnippet,
    citedIdsCsv,
    isHelpful,
    modelVersion,
    createdAt,
  ];
}

class GuideFeedbackInclude extends _is.IncludeObject {
  GuideFeedbackInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GuideFeedback.t;
}

class GuideFeedbackIncludeList extends _is.IncludeList {
  GuideFeedbackIncludeList._({
    _is.WhereExpressionBuilder<GuideFeedbackTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GuideFeedback.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GuideFeedback.t;
}

class GuideFeedbackRepository {
  const GuideFeedbackRepository._();

  /// Returns a list of [GuideFeedback]s matching the given query parameters.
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
  Future<List<GuideFeedback>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideFeedbackTable>? orderBy,
    _is.OrderByListBuilder<GuideFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GuideFeedback>(
      where: where?.call(GuideFeedback.t),
      orderBy: orderBy?.call(GuideFeedback.t),
      orderByList: orderByList?.call(GuideFeedback.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GuideFeedback]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GuideFeedback.t`.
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
  _ida.Stream<List<GuideFeedback>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideFeedbackTable>? orderBy,
    _is.OrderByListBuilder<GuideFeedbackTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GuideFeedback>(
      where: where?.call(GuideFeedback.t),
      orderBy: orderBy?.call(GuideFeedback.t),
      orderByList: orderByList?.call(GuideFeedback.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GuideFeedback] matching the given query parameters.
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
  Future<GuideFeedback?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideFeedbackTable>? where,
    int? offset,
    _is.OrderByBuilder<GuideFeedbackTable>? orderBy,
    _is.OrderByListBuilder<GuideFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GuideFeedback>(
      where: where?.call(GuideFeedback.t),
      orderBy: orderBy?.call(GuideFeedback.t),
      orderByList: orderByList?.call(GuideFeedback.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GuideFeedback] by its [id] or null if no such row exists.
  Future<GuideFeedback?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GuideFeedback>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GuideFeedback]s in the list and returns the inserted rows.
  ///
  /// The returned [GuideFeedback]s will have their `id` fields set.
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
  Future<List<GuideFeedback>> insert(
    _is.DatabaseSession session,
    List<GuideFeedback> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GuideFeedback>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GuideFeedback] and returns the inserted row.
  ///
  /// The returned [GuideFeedback] will have its `id` field set.
  Future<GuideFeedback> insertRow(
    _is.DatabaseSession session,
    GuideFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GuideFeedback>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GuideFeedback]s in the list and returns the resulting rows.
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
  /// The returned [GuideFeedback]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuideFeedback>> upsert(
    _is.DatabaseSession session,
    List<GuideFeedback> rows, {
    required _is.ColumnSelections<GuideFeedbackTable> conflictColumns,
    _is.ColumnSelections<GuideFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<GuideFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GuideFeedback>(
      rows,
      conflictColumns: conflictColumns(GuideFeedback.t),
      updateColumns: updateColumns?.call(GuideFeedback.t),
      updateWhere: updateWhere?.call(GuideFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GuideFeedback] and returns the resulting row.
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
  /// The returned [GuideFeedback] will have its `id` field set.
  Future<GuideFeedback?> upsertRow(
    _is.DatabaseSession session,
    GuideFeedback row, {
    required _is.ColumnSelections<GuideFeedbackTable> conflictColumns,
    _is.ColumnSelections<GuideFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<GuideFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GuideFeedback>(
      row,
      conflictColumns: conflictColumns(GuideFeedback.t),
      updateColumns: updateColumns?.call(GuideFeedback.t),
      updateWhere: updateWhere?.call(GuideFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates all [GuideFeedback]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuideFeedback>> update(
    _is.DatabaseSession session,
    List<GuideFeedback> rows, {
    _is.ColumnSelections<GuideFeedbackTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GuideFeedback>(
      rows,
      columns: columns?.call(GuideFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GuideFeedback]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GuideFeedback> updateRow(
    _is.DatabaseSession session,
    GuideFeedback row, {
    _is.ColumnSelections<GuideFeedbackTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GuideFeedback>(
      row,
      columns: columns?.call(GuideFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GuideFeedback] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GuideFeedback?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GuideFeedbackUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GuideFeedback>(
      id,
      columnValues: columnValues(GuideFeedback.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GuideFeedback]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuideFeedback>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GuideFeedbackUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GuideFeedbackTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuideFeedbackTable>? orderBy,
    _is.OrderByListBuilder<GuideFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GuideFeedback>(
      columnValues: columnValues(GuideFeedback.t.updateTable),
      where: where(GuideFeedback.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuideFeedback.t),
      orderByList: orderByList?.call(GuideFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GuideFeedback]s in the list and returns the deleted rows.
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
  Future<List<GuideFeedback>> delete(
    _is.DatabaseSession session,
    List<GuideFeedback> rows, {
    _is.OrderByBuilder<GuideFeedbackTable>? orderBy,
    _is.OrderByListBuilder<GuideFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GuideFeedback>(
      rows,
      orderBy: orderBy?.call(GuideFeedback.t),
      orderByList: orderByList?.call(GuideFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GuideFeedback].
  Future<GuideFeedback> deleteRow(
    _is.DatabaseSession session,
    GuideFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GuideFeedback>(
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
  Future<List<GuideFeedback>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuideFeedbackTable> where,
    _is.OrderByBuilder<GuideFeedbackTable>? orderBy,
    _is.OrderByListBuilder<GuideFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GuideFeedback>(
      where: where(GuideFeedback.t),
      orderBy: orderBy?.call(GuideFeedback.t),
      orderByList: orderByList?.call(GuideFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuideFeedbackTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GuideFeedback>(
      where: where?.call(GuideFeedback.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GuideFeedback] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuideFeedbackTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GuideFeedback>(
      where: where(GuideFeedback.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
