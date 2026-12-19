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
import '../enums/prevention_category.dart' as _ikj8ii99;
import '../enums/prevention_priority.dart' as _iqtjejfz;
import '../enums/prevention_status.dart' as _ilyuggoq;
import '../enums/review_state.dart' as _iqo0f1rs;

abstract class PreventionMeasure
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PreventionMeasure._({
    this.id,
    required this.placeId,
    required this.category,
    required this.title,
    required this.description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    required this.responsibleDepartment,
    required this.sourceName,
    required this.sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) : priority = priority ?? _iqtjejfz.PreventionPriority.medium,
       status = status ?? _ilyuggoq.PreventionStatus.planned,
       reviewState = reviewState ?? _iqo0f1rs.ReviewState.pendingOfficialReview,
       updatedAt = updatedAt ?? DateTime.now();

  factory PreventionMeasure({
    int? id,
    required int placeId,
    required _ikj8ii99.PreventionCategory category,
    required String title,
    required String description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    required String responsibleDepartment,
    required String sourceName,
    required String sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) = _PreventionMeasureImpl;

  factory PreventionMeasure.fromJson(Map<String, dynamic> jsonSerialization) {
    return PreventionMeasure(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      category: _ikj8ii99.PreventionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      priority: jsonSerialization['priority'] == null
          ? null
          : _iqtjejfz.PreventionPriority.fromJson(
              (jsonSerialization['priority'] as String),
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ilyuggoq.PreventionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      responsibleDepartment:
          jsonSerialization['responsibleDepartment'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      reviewState: jsonSerialization['reviewState'] == null
          ? null
          : _iqo0f1rs.ReviewState.fromJson(
              (jsonSerialization['reviewState'] as String),
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = PreventionMeasureTable();

  static const db = PreventionMeasureRepository._();

  @override
  int? id;

  int placeId;

  _ikj8ii99.PreventionCategory category;

  String title;

  String description;

  _iqtjejfz.PreventionPriority priority;

  _ilyuggoq.PreventionStatus status;

  String responsibleDepartment;

  String sourceName;

  String sourceUrl;

  _iqo0f1rs.ReviewState reviewState;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PreventionMeasure]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PreventionMeasure copyWith({
    int? id,
    int? placeId,
    _ikj8ii99.PreventionCategory? category,
    String? title,
    String? description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    String? responsibleDepartment,
    String? sourceName,
    String? sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PreventionMeasure',
      if (id != null) 'id': id,
      'placeId': placeId,
      'category': category.toJson(),
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'responsibleDepartment': responsibleDepartment,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'reviewState': reviewState.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PreventionMeasure',
      if (id != null) 'id': id,
      'placeId': placeId,
      'category': category.toJson(),
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'responsibleDepartment': responsibleDepartment,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'reviewState': reviewState.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PreventionMeasureInclude include() {
    return PreventionMeasureInclude._();
  }

  static PreventionMeasureIncludeList includeList({
    _is.WhereExpressionBuilder<PreventionMeasureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreventionMeasureTable>? orderBy,
    _is.OrderByListBuilder<PreventionMeasureTable>? orderByList,
    PreventionMeasureInclude? include,
  }) {
    return PreventionMeasureIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PreventionMeasure.t),
      orderByList: orderByList?.call(PreventionMeasure.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PreventionMeasureImpl extends PreventionMeasure {
  _PreventionMeasureImpl({
    int? id,
    required int placeId,
    required _ikj8ii99.PreventionCategory category,
    required String title,
    required String description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    required String responsibleDepartment,
    required String sourceName,
    required String sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         placeId: placeId,
         category: category,
         title: title,
         description: description,
         priority: priority,
         status: status,
         responsibleDepartment: responsibleDepartment,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         reviewState: reviewState,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PreventionMeasure]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PreventionMeasure copyWith({
    Object? id = _Undefined,
    int? placeId,
    _ikj8ii99.PreventionCategory? category,
    String? title,
    String? description,
    _iqtjejfz.PreventionPriority? priority,
    _ilyuggoq.PreventionStatus? status,
    String? responsibleDepartment,
    String? sourceName,
    String? sourceUrl,
    _iqo0f1rs.ReviewState? reviewState,
    DateTime? updatedAt,
  }) {
    return PreventionMeasure(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      responsibleDepartment:
          responsibleDepartment ?? this.responsibleDepartment,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      reviewState: reviewState ?? this.reviewState,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PreventionMeasureUpdateTable
    extends _is.UpdateTable<PreventionMeasureTable> {
  PreventionMeasureUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<_ikj8ii99.PreventionCategory, _ikj8ii99.PreventionCategory>
  category(_ikj8ii99.PreventionCategory value) => _is.ColumnValue(
    table.category,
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

  _is.ColumnValue<_iqtjejfz.PreventionPriority, _iqtjejfz.PreventionPriority>
  priority(_iqtjejfz.PreventionPriority value) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<_ilyuggoq.PreventionStatus, _ilyuggoq.PreventionStatus>
  status(_ilyuggoq.PreventionStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> responsibleDepartment(String value) =>
      _is.ColumnValue(
        table.responsibleDepartment,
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

  _is.ColumnValue<_iqo0f1rs.ReviewState, _iqo0f1rs.ReviewState> reviewState(
    _iqo0f1rs.ReviewState value,
  ) => _is.ColumnValue(
    table.reviewState,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PreventionMeasureTable extends _is.Table<int?> {
  PreventionMeasureTable({super.tableRelation})
    : super(tableName: 'prevention_measure') {
    updateTable = PreventionMeasureUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    priority = _is.ColumnEnum(
      'priority',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    responsibleDepartment = _is.ColumnString(
      'responsibleDepartment',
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
    reviewState = _is.ColumnEnum(
      'reviewState',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final PreventionMeasureUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnEnum<_ikj8ii99.PreventionCategory> category;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_iqtjejfz.PreventionPriority> priority;

  late final _is.ColumnEnum<_ilyuggoq.PreventionStatus> status;

  late final _is.ColumnString responsibleDepartment;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnEnum<_iqo0f1rs.ReviewState> reviewState;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    category,
    title,
    description,
    priority,
    status,
    responsibleDepartment,
    sourceName,
    sourceUrl,
    reviewState,
    updatedAt,
  ];
}

class PreventionMeasureInclude extends _is.IncludeObject {
  PreventionMeasureInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PreventionMeasure.t;
}

class PreventionMeasureIncludeList extends _is.IncludeList {
  PreventionMeasureIncludeList._({
    _is.WhereExpressionBuilder<PreventionMeasureTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PreventionMeasure.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PreventionMeasure.t;
}

class PreventionMeasureRepository {
  const PreventionMeasureRepository._();

  /// Returns a list of [PreventionMeasure]s matching the given query parameters.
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
  Future<List<PreventionMeasure>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreventionMeasureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreventionMeasureTable>? orderBy,
    _is.OrderByListBuilder<PreventionMeasureTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PreventionMeasure>(
      where: where?.call(PreventionMeasure.t),
      orderBy: orderBy?.call(PreventionMeasure.t),
      orderByList: orderByList?.call(PreventionMeasure.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PreventionMeasure]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PreventionMeasure.t`.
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
  _ida.Stream<List<PreventionMeasure>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreventionMeasureTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreventionMeasureTable>? orderBy,
    _is.OrderByListBuilder<PreventionMeasureTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PreventionMeasure>(
      where: where?.call(PreventionMeasure.t),
      orderBy: orderBy?.call(PreventionMeasure.t),
      orderByList: orderByList?.call(PreventionMeasure.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PreventionMeasure] matching the given query parameters.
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
  Future<PreventionMeasure?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreventionMeasureTable>? where,
    int? offset,
    _is.OrderByBuilder<PreventionMeasureTable>? orderBy,
    _is.OrderByListBuilder<PreventionMeasureTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PreventionMeasure>(
      where: where?.call(PreventionMeasure.t),
      orderBy: orderBy?.call(PreventionMeasure.t),
      orderByList: orderByList?.call(PreventionMeasure.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PreventionMeasure] by its [id] or null if no such row exists.
  Future<PreventionMeasure?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PreventionMeasure>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PreventionMeasure]s in the list and returns the inserted rows.
  ///
  /// The returned [PreventionMeasure]s will have their `id` fields set.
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
  Future<List<PreventionMeasure>> insert(
    _is.DatabaseSession session,
    List<PreventionMeasure> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PreventionMeasure>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PreventionMeasure] and returns the inserted row.
  ///
  /// The returned [PreventionMeasure] will have its `id` field set.
  Future<PreventionMeasure> insertRow(
    _is.DatabaseSession session,
    PreventionMeasure row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PreventionMeasure>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PreventionMeasure]s in the list and returns the resulting rows.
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
  /// The returned [PreventionMeasure]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PreventionMeasure>> upsert(
    _is.DatabaseSession session,
    List<PreventionMeasure> rows, {
    required _is.ColumnSelections<PreventionMeasureTable> conflictColumns,
    _is.ColumnSelections<PreventionMeasureTable>? updateColumns,
    _is.WhereExpressionBuilder<PreventionMeasureTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PreventionMeasure>(
      rows,
      conflictColumns: conflictColumns(PreventionMeasure.t),
      updateColumns: updateColumns?.call(PreventionMeasure.t),
      updateWhere: updateWhere?.call(PreventionMeasure.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PreventionMeasure] and returns the resulting row.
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
  /// The returned [PreventionMeasure] will have its `id` field set.
  Future<PreventionMeasure?> upsertRow(
    _is.DatabaseSession session,
    PreventionMeasure row, {
    required _is.ColumnSelections<PreventionMeasureTable> conflictColumns,
    _is.ColumnSelections<PreventionMeasureTable>? updateColumns,
    _is.WhereExpressionBuilder<PreventionMeasureTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PreventionMeasure>(
      row,
      conflictColumns: conflictColumns(PreventionMeasure.t),
      updateColumns: updateColumns?.call(PreventionMeasure.t),
      updateWhere: updateWhere?.call(PreventionMeasure.t),
      transaction: transaction,
    );
  }

  /// Updates all [PreventionMeasure]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PreventionMeasure>> update(
    _is.DatabaseSession session,
    List<PreventionMeasure> rows, {
    _is.ColumnSelections<PreventionMeasureTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PreventionMeasure>(
      rows,
      columns: columns?.call(PreventionMeasure.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PreventionMeasure]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PreventionMeasure> updateRow(
    _is.DatabaseSession session,
    PreventionMeasure row, {
    _is.ColumnSelections<PreventionMeasureTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PreventionMeasure>(
      row,
      columns: columns?.call(PreventionMeasure.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PreventionMeasure] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PreventionMeasure?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PreventionMeasureUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PreventionMeasure>(
      id,
      columnValues: columnValues(PreventionMeasure.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PreventionMeasure]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PreventionMeasure>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PreventionMeasureUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PreventionMeasureTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreventionMeasureTable>? orderBy,
    _is.OrderByListBuilder<PreventionMeasureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PreventionMeasure>(
      columnValues: columnValues(PreventionMeasure.t.updateTable),
      where: where(PreventionMeasure.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PreventionMeasure.t),
      orderByList: orderByList?.call(PreventionMeasure.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PreventionMeasure]s in the list and returns the deleted rows.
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
  Future<List<PreventionMeasure>> delete(
    _is.DatabaseSession session,
    List<PreventionMeasure> rows, {
    _is.OrderByBuilder<PreventionMeasureTable>? orderBy,
    _is.OrderByListBuilder<PreventionMeasureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PreventionMeasure>(
      rows,
      orderBy: orderBy?.call(PreventionMeasure.t),
      orderByList: orderByList?.call(PreventionMeasure.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PreventionMeasure].
  Future<PreventionMeasure> deleteRow(
    _is.DatabaseSession session,
    PreventionMeasure row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PreventionMeasure>(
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
  Future<List<PreventionMeasure>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PreventionMeasureTable> where,
    _is.OrderByBuilder<PreventionMeasureTable>? orderBy,
    _is.OrderByListBuilder<PreventionMeasureTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PreventionMeasure>(
      where: where(PreventionMeasure.t),
      orderBy: orderBy?.call(PreventionMeasure.t),
      orderByList: orderByList?.call(PreventionMeasure.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreventionMeasureTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PreventionMeasure>(
      where: where?.call(PreventionMeasure.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PreventionMeasure] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PreventionMeasureTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PreventionMeasure>(
      where: where(PreventionMeasure.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
