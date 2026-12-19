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

abstract class TimelineEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TimelineEvent._({
    this.id,
    required this.placeId,
    required this.yearSort,
    required this.yearLabel,
    bool? isApproximate,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.verificationLabel,
    required this.sourceName,
    required this.sourceUrl,
    int? sortOrder,
  }) : isApproximate = isApproximate ?? false,
       sortOrder = sortOrder ?? 0;

  factory TimelineEvent({
    int? id,
    required int placeId,
    required int yearSort,
    required String yearLabel,
    bool? isApproximate,
    required String title,
    required String description,
    String? imageUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    int? sortOrder,
  }) = _TimelineEventImpl;

  factory TimelineEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return TimelineEvent(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      yearSort: jsonSerialization['yearSort'] as int,
      yearLabel: jsonSerialization['yearLabel'] as String,
      isApproximate: jsonSerialization['isApproximate'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isApproximate']),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int?,
    );
  }

  static final t = TimelineEventTable();

  static const db = TimelineEventRepository._();

  @override
  int? id;

  int placeId;

  int yearSort;

  String yearLabel;

  bool isApproximate;

  String title;

  String description;

  String? imageUrl;

  _isjawvgs.VerificationLabel verificationLabel;

  String sourceName;

  String sourceUrl;

  int sortOrder;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TimelineEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TimelineEvent copyWith({
    int? id,
    int? placeId,
    int? yearSort,
    String? yearLabel,
    bool? isApproximate,
    String? title,
    String? description,
    String? imageUrl,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TimelineEvent',
      if (id != null) 'id': id,
      'placeId': placeId,
      'yearSort': yearSort,
      'yearLabel': yearLabel,
      'isApproximate': isApproximate,
      'title': title,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TimelineEvent',
      if (id != null) 'id': id,
      'placeId': placeId,
      'yearSort': yearSort,
      'yearLabel': yearLabel,
      'isApproximate': isApproximate,
      'title': title,
      'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'sortOrder': sortOrder,
    };
  }

  static TimelineEventInclude include() {
    return TimelineEventInclude._();
  }

  static TimelineEventIncludeList includeList({
    _is.WhereExpressionBuilder<TimelineEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TimelineEventTable>? orderBy,
    _is.OrderByListBuilder<TimelineEventTable>? orderByList,
    TimelineEventInclude? include,
  }) {
    return TimelineEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TimelineEvent.t),
      orderByList: orderByList?.call(TimelineEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TimelineEventImpl extends TimelineEvent {
  _TimelineEventImpl({
    int? id,
    required int placeId,
    required int yearSort,
    required String yearLabel,
    bool? isApproximate,
    required String title,
    required String description,
    String? imageUrl,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    int? sortOrder,
  }) : super._(
         id: id,
         placeId: placeId,
         yearSort: yearSort,
         yearLabel: yearLabel,
         isApproximate: isApproximate,
         title: title,
         description: description,
         imageUrl: imageUrl,
         verificationLabel: verificationLabel,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [TimelineEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TimelineEvent copyWith({
    Object? id = _Undefined,
    int? placeId,
    int? yearSort,
    String? yearLabel,
    bool? isApproximate,
    String? title,
    String? description,
    Object? imageUrl = _Undefined,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    int? sortOrder,
  }) {
    return TimelineEvent(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      yearSort: yearSort ?? this.yearSort,
      yearLabel: yearLabel ?? this.yearLabel,
      isApproximate: isApproximate ?? this.isApproximate,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      verificationLabel: verificationLabel ?? this.verificationLabel,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

class TimelineEventUpdateTable extends _is.UpdateTable<TimelineEventTable> {
  TimelineEventUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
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

  _is.ColumnValue<bool, bool> isApproximate(bool value) => _is.ColumnValue(
    table.isApproximate,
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

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<_isjawvgs.VerificationLabel, _isjawvgs.VerificationLabel>
  verificationLabel(_isjawvgs.VerificationLabel value) => _is.ColumnValue(
    table.verificationLabel,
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

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );
}

class TimelineEventTable extends _is.Table<int?> {
  TimelineEventTable({super.tableRelation})
    : super(tableName: 'timeline_event') {
    updateTable = TimelineEventUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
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
    isApproximate = _is.ColumnBool(
      'isApproximate',
      this,
      hasDefault: true,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    verificationLabel = _is.ColumnEnum(
      'verificationLabel',
      this,
      _is.EnumSerialization.byName,
    );
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    sourceUrl = _is.ColumnString(
      'sourceUrl',
      this,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
      hasDefault: true,
    );
  }

  late final TimelineEventUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnInt yearSort;

  late final _is.ColumnString yearLabel;

  late final _is.ColumnBool isApproximate;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnEnum<_isjawvgs.VerificationLabel> verificationLabel;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnInt sortOrder;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    yearSort,
    yearLabel,
    isApproximate,
    title,
    description,
    imageUrl,
    verificationLabel,
    sourceName,
    sourceUrl,
    sortOrder,
  ];
}

class TimelineEventInclude extends _is.IncludeObject {
  TimelineEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TimelineEvent.t;
}

class TimelineEventIncludeList extends _is.IncludeList {
  TimelineEventIncludeList._({
    _is.WhereExpressionBuilder<TimelineEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TimelineEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TimelineEvent.t;
}

class TimelineEventRepository {
  const TimelineEventRepository._();

  /// Returns a list of [TimelineEvent]s matching the given query parameters.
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
  Future<List<TimelineEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TimelineEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TimelineEventTable>? orderBy,
    _is.OrderByListBuilder<TimelineEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TimelineEvent>(
      where: where?.call(TimelineEvent.t),
      orderBy: orderBy?.call(TimelineEvent.t),
      orderByList: orderByList?.call(TimelineEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TimelineEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TimelineEvent.t`.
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
  _ida.Stream<List<TimelineEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TimelineEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TimelineEventTable>? orderBy,
    _is.OrderByListBuilder<TimelineEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TimelineEvent>(
      where: where?.call(TimelineEvent.t),
      orderBy: orderBy?.call(TimelineEvent.t),
      orderByList: orderByList?.call(TimelineEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TimelineEvent] matching the given query parameters.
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
  Future<TimelineEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TimelineEventTable>? where,
    int? offset,
    _is.OrderByBuilder<TimelineEventTable>? orderBy,
    _is.OrderByListBuilder<TimelineEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TimelineEvent>(
      where: where?.call(TimelineEvent.t),
      orderBy: orderBy?.call(TimelineEvent.t),
      orderByList: orderByList?.call(TimelineEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TimelineEvent] by its [id] or null if no such row exists.
  Future<TimelineEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TimelineEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TimelineEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [TimelineEvent]s will have their `id` fields set.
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
  Future<List<TimelineEvent>> insert(
    _is.DatabaseSession session,
    List<TimelineEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TimelineEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TimelineEvent] and returns the inserted row.
  ///
  /// The returned [TimelineEvent] will have its `id` field set.
  Future<TimelineEvent> insertRow(
    _is.DatabaseSession session,
    TimelineEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TimelineEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TimelineEvent]s in the list and returns the resulting rows.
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
  /// The returned [TimelineEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TimelineEvent>> upsert(
    _is.DatabaseSession session,
    List<TimelineEvent> rows, {
    required _is.ColumnSelections<TimelineEventTable> conflictColumns,
    _is.ColumnSelections<TimelineEventTable>? updateColumns,
    _is.WhereExpressionBuilder<TimelineEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TimelineEvent>(
      rows,
      conflictColumns: conflictColumns(TimelineEvent.t),
      updateColumns: updateColumns?.call(TimelineEvent.t),
      updateWhere: updateWhere?.call(TimelineEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TimelineEvent] and returns the resulting row.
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
  /// The returned [TimelineEvent] will have its `id` field set.
  Future<TimelineEvent?> upsertRow(
    _is.DatabaseSession session,
    TimelineEvent row, {
    required _is.ColumnSelections<TimelineEventTable> conflictColumns,
    _is.ColumnSelections<TimelineEventTable>? updateColumns,
    _is.WhereExpressionBuilder<TimelineEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TimelineEvent>(
      row,
      conflictColumns: conflictColumns(TimelineEvent.t),
      updateColumns: updateColumns?.call(TimelineEvent.t),
      updateWhere: updateWhere?.call(TimelineEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [TimelineEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TimelineEvent>> update(
    _is.DatabaseSession session,
    List<TimelineEvent> rows, {
    _is.ColumnSelections<TimelineEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TimelineEvent>(
      rows,
      columns: columns?.call(TimelineEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TimelineEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TimelineEvent> updateRow(
    _is.DatabaseSession session,
    TimelineEvent row, {
    _is.ColumnSelections<TimelineEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TimelineEvent>(
      row,
      columns: columns?.call(TimelineEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TimelineEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TimelineEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TimelineEventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TimelineEvent>(
      id,
      columnValues: columnValues(TimelineEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TimelineEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TimelineEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TimelineEventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TimelineEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TimelineEventTable>? orderBy,
    _is.OrderByListBuilder<TimelineEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TimelineEvent>(
      columnValues: columnValues(TimelineEvent.t.updateTable),
      where: where(TimelineEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TimelineEvent.t),
      orderByList: orderByList?.call(TimelineEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TimelineEvent]s in the list and returns the deleted rows.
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
  Future<List<TimelineEvent>> delete(
    _is.DatabaseSession session,
    List<TimelineEvent> rows, {
    _is.OrderByBuilder<TimelineEventTable>? orderBy,
    _is.OrderByListBuilder<TimelineEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TimelineEvent>(
      rows,
      orderBy: orderBy?.call(TimelineEvent.t),
      orderByList: orderByList?.call(TimelineEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TimelineEvent].
  Future<TimelineEvent> deleteRow(
    _is.DatabaseSession session,
    TimelineEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TimelineEvent>(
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
  Future<List<TimelineEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TimelineEventTable> where,
    _is.OrderByBuilder<TimelineEventTable>? orderBy,
    _is.OrderByListBuilder<TimelineEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TimelineEvent>(
      where: where(TimelineEvent.t),
      orderBy: orderBy?.call(TimelineEvent.t),
      orderByList: orderByList?.call(TimelineEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TimelineEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TimelineEvent>(
      where: where?.call(TimelineEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TimelineEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TimelineEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TimelineEvent>(
      where: where(TimelineEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
