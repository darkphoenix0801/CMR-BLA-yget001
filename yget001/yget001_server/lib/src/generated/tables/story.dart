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
import '../enums/story_category.dart' as _iw6i3ix9;
import '../enums/verification_label.dart' as _isjawvgs;

abstract class Story implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Story._({
    this.id,
    required this.placeId,
    required this.title,
    required this.category,
    required this.summary,
    required this.bodyMarkdown,
    required this.heroImageUrl,
    int? readTimeMinutes,
    required this.verificationLabel,
    required this.sourceName,
    required this.sourceUrl,
    required this.authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) : readTimeMinutes = readTimeMinutes ?? 3,
       isPublished = isPublished ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Story({
    int? id,
    required int placeId,
    required String title,
    required _iw6i3ix9.StoryCategory category,
    required String summary,
    required String bodyMarkdown,
    required String heroImageUrl,
    int? readTimeMinutes,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    required String authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) = _StoryImpl;

  factory Story.fromJson(Map<String, dynamic> jsonSerialization) {
    return Story(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      title: jsonSerialization['title'] as String,
      category: _iw6i3ix9.StoryCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      summary: jsonSerialization['summary'] as String,
      bodyMarkdown: jsonSerialization['bodyMarkdown'] as String,
      heroImageUrl: jsonSerialization['heroImageUrl'] as String,
      readTimeMinutes: jsonSerialization['readTimeMinutes'] as int?,
      verificationLabel: _isjawvgs.VerificationLabel.fromJson(
        (jsonSerialization['verificationLabel'] as String),
      ),
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      authorName: jsonSerialization['authorName'] as String,
      isPublished: jsonSerialization['isPublished'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPublished']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StoryTable();

  static const db = StoryRepository._();

  @override
  int? id;

  int placeId;

  String title;

  _iw6i3ix9.StoryCategory category;

  String summary;

  String bodyMarkdown;

  String heroImageUrl;

  int readTimeMinutes;

  _isjawvgs.VerificationLabel verificationLabel;

  String sourceName;

  String sourceUrl;

  String authorName;

  bool isPublished;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Story copyWith({
    int? id,
    int? placeId,
    String? title,
    _iw6i3ix9.StoryCategory? category,
    String? summary,
    String? bodyMarkdown,
    String? heroImageUrl,
    int? readTimeMinutes,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    String? authorName,
    bool? isPublished,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'category': category.toJson(),
      'summary': summary,
      'bodyMarkdown': bodyMarkdown,
      'heroImageUrl': heroImageUrl,
      'readTimeMinutes': readTimeMinutes,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'authorName': authorName,
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'category': category.toJson(),
      'summary': summary,
      'bodyMarkdown': bodyMarkdown,
      'heroImageUrl': heroImageUrl,
      'readTimeMinutes': readTimeMinutes,
      'verificationLabel': verificationLabel.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'authorName': authorName,
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
    };
  }

  static StoryInclude include() {
    return StoryInclude._();
  }

  static StoryIncludeList includeList({
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    StoryInclude? include,
  }) {
    return StoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryImpl extends Story {
  _StoryImpl({
    int? id,
    required int placeId,
    required String title,
    required _iw6i3ix9.StoryCategory category,
    required String summary,
    required String bodyMarkdown,
    required String heroImageUrl,
    int? readTimeMinutes,
    required _isjawvgs.VerificationLabel verificationLabel,
    required String sourceName,
    required String sourceUrl,
    required String authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         title: title,
         category: category,
         summary: summary,
         bodyMarkdown: bodyMarkdown,
         heroImageUrl: heroImageUrl,
         readTimeMinutes: readTimeMinutes,
         verificationLabel: verificationLabel,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         authorName: authorName,
         isPublished: isPublished,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Story copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? title,
    _iw6i3ix9.StoryCategory? category,
    String? summary,
    String? bodyMarkdown,
    String? heroImageUrl,
    int? readTimeMinutes,
    _isjawvgs.VerificationLabel? verificationLabel,
    String? sourceName,
    String? sourceUrl,
    String? authorName,
    bool? isPublished,
    DateTime? createdAt,
  }) {
    return Story(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      title: title ?? this.title,
      category: category ?? this.category,
      summary: summary ?? this.summary,
      bodyMarkdown: bodyMarkdown ?? this.bodyMarkdown,
      heroImageUrl: heroImageUrl ?? this.heroImageUrl,
      readTimeMinutes: readTimeMinutes ?? this.readTimeMinutes,
      verificationLabel: verificationLabel ?? this.verificationLabel,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      authorName: authorName ?? this.authorName,
      isPublished: isPublished ?? this.isPublished,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StoryUpdateTable extends _is.UpdateTable<StoryTable> {
  StoryUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<_iw6i3ix9.StoryCategory, _iw6i3ix9.StoryCategory> category(
    _iw6i3ix9.StoryCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> bodyMarkdown(String value) => _is.ColumnValue(
    table.bodyMarkdown,
    value,
  );

  _is.ColumnValue<String, String> heroImageUrl(String value) => _is.ColumnValue(
    table.heroImageUrl,
    value,
  );

  _is.ColumnValue<int, int> readTimeMinutes(int value) => _is.ColumnValue(
    table.readTimeMinutes,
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

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<bool, bool> isPublished(bool value) => _is.ColumnValue(
    table.isPublished,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StoryTable extends _is.Table<int?> {
  StoryTable({super.tableRelation}) : super(tableName: 'story') {
    updateTable = StoryUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    bodyMarkdown = _is.ColumnString(
      'bodyMarkdown',
      this,
    );
    heroImageUrl = _is.ColumnString(
      'heroImageUrl',
      this,
    );
    readTimeMinutes = _is.ColumnInt(
      'readTimeMinutes',
      this,
      hasDefault: true,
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
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    isPublished = _is.ColumnBool(
      'isPublished',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final StoryUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnString title;

  late final _is.ColumnEnum<_iw6i3ix9.StoryCategory> category;

  late final _is.ColumnString summary;

  late final _is.ColumnString bodyMarkdown;

  late final _is.ColumnString heroImageUrl;

  late final _is.ColumnInt readTimeMinutes;

  late final _is.ColumnEnum<_isjawvgs.VerificationLabel> verificationLabel;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnString authorName;

  late final _is.ColumnBool isPublished;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    title,
    category,
    summary,
    bodyMarkdown,
    heroImageUrl,
    readTimeMinutes,
    verificationLabel,
    sourceName,
    sourceUrl,
    authorName,
    isPublished,
    createdAt,
  ];
}

class StoryInclude extends _is.IncludeObject {
  StoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Story.t;
}

class StoryIncludeList extends _is.IncludeList {
  StoryIncludeList._({
    _is.WhereExpressionBuilder<StoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Story.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Story.t;
}

class StoryRepository {
  const StoryRepository._();

  /// Returns a list of [Story]s matching the given query parameters.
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
  Future<List<Story>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Story>(
      where: where?.call(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Story]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Story.t`.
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
  _ida.Stream<List<Story>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Story>(
      where: where?.call(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Story] matching the given query parameters.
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
  Future<Story?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Story>(
      where: where?.call(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Story] by its [id] or null if no such row exists.
  Future<Story?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Story>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Story]s in the list and returns the inserted rows.
  ///
  /// The returned [Story]s will have their `id` fields set.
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
  Future<List<Story>> insert(
    _is.DatabaseSession session,
    List<Story> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Story>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Story] and returns the inserted row.
  ///
  /// The returned [Story] will have its `id` field set.
  Future<Story> insertRow(
    _is.DatabaseSession session,
    Story row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Story>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Story]s in the list and returns the resulting rows.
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
  /// The returned [Story]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> upsert(
    _is.DatabaseSession session,
    List<Story> rows, {
    required _is.ColumnSelections<StoryTable> conflictColumns,
    _is.ColumnSelections<StoryTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Story>(
      rows,
      conflictColumns: conflictColumns(Story.t),
      updateColumns: updateColumns?.call(Story.t),
      updateWhere: updateWhere?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Story] and returns the resulting row.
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
  /// The returned [Story] will have its `id` field set.
  Future<Story?> upsertRow(
    _is.DatabaseSession session,
    Story row, {
    required _is.ColumnSelections<StoryTable> conflictColumns,
    _is.ColumnSelections<StoryTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Story>(
      row,
      conflictColumns: conflictColumns(Story.t),
      updateColumns: updateColumns?.call(Story.t),
      updateWhere: updateWhere?.call(Story.t),
      transaction: transaction,
    );
  }

  /// Updates all [Story]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> update(
    _is.DatabaseSession session,
    List<Story> rows, {
    _is.ColumnSelections<StoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Story>(
      rows,
      columns: columns?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Story]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Story> updateRow(
    _is.DatabaseSession session,
    Story row, {
    _is.ColumnSelections<StoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Story>(
      row,
      columns: columns?.call(Story.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Story] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Story?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Story>(
      id,
      columnValues: columnValues(Story.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Story]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Story>(
      columnValues: columnValues(Story.t.updateTable),
      where: where(Story.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Story]s in the list and returns the deleted rows.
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
  Future<List<Story>> delete(
    _is.DatabaseSession session,
    List<Story> rows, {
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Story>(
      rows,
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Story].
  Future<Story> deleteRow(
    _is.DatabaseSession session,
    Story row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Story>(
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
  Future<List<Story>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryTable> where,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Story>(
      where: where(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Story>(
      where: where?.call(Story.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Story] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Story>(
      where: where(Story.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
