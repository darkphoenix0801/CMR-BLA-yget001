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
import '../enums/damage_category.dart' as _immgi2hj;
import '../enums/damage_report_status.dart' as _i24eaclj;

abstract class DamageReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DamageReport._({
    this.id,
    required this.placeId,
    required this.reporterUserId,
    required this.category,
    required this.description,
    this.photoUrl,
    this.latitude,
    this.longitude,
    _i24eaclj.DamageReportStatus? status,
    this.officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i24eaclj.DamageReportStatus.submitted,
       exifStrippedConfirmed = exifStrippedConfirmed ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DamageReport({
    int? id,
    required int placeId,
    required String reporterUserId,
    required _immgi2hj.DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _i24eaclj.DamageReportStatus? status,
    String? officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DamageReportImpl;

  factory DamageReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return DamageReport(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      reporterUserId: jsonSerialization['reporterUserId'] as String,
      category: _immgi2hj.DamageCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      description: jsonSerialization['description'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      status: jsonSerialization['status'] == null
          ? null
          : _i24eaclj.DamageReportStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      officialNote: jsonSerialization['officialNote'] as String?,
      exifStrippedConfirmed: jsonSerialization['exifStrippedConfirmed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['exifStrippedConfirmed'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = DamageReportTable();

  static const db = DamageReportRepository._();

  @override
  int? id;

  int placeId;

  String reporterUserId;

  _immgi2hj.DamageCategory category;

  String description;

  String? photoUrl;

  double? latitude;

  double? longitude;

  _i24eaclj.DamageReportStatus status;

  String? officialNote;

  bool exifStrippedConfirmed;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DamageReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DamageReport copyWith({
    int? id,
    int? placeId,
    String? reporterUserId,
    _immgi2hj.DamageCategory? category,
    String? description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _i24eaclj.DamageReportStatus? status,
    String? officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DamageReport',
      if (id != null) 'id': id,
      'placeId': placeId,
      'reporterUserId': reporterUserId,
      'category': category.toJson(),
      'description': description,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'status': status.toJson(),
      if (officialNote != null) 'officialNote': officialNote,
      'exifStrippedConfirmed': exifStrippedConfirmed,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DamageReport',
      if (id != null) 'id': id,
      'placeId': placeId,
      'reporterUserId': reporterUserId,
      'category': category.toJson(),
      'description': description,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'status': status.toJson(),
      if (officialNote != null) 'officialNote': officialNote,
      'exifStrippedConfirmed': exifStrippedConfirmed,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DamageReportInclude include() {
    return DamageReportInclude._();
  }

  static DamageReportIncludeList includeList({
    _is.WhereExpressionBuilder<DamageReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DamageReportTable>? orderBy,
    _is.OrderByListBuilder<DamageReportTable>? orderByList,
    DamageReportInclude? include,
  }) {
    return DamageReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DamageReport.t),
      orderByList: orderByList?.call(DamageReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DamageReportImpl extends DamageReport {
  _DamageReportImpl({
    int? id,
    required int placeId,
    required String reporterUserId,
    required _immgi2hj.DamageCategory category,
    required String description,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _i24eaclj.DamageReportStatus? status,
    String? officialNote,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         placeId: placeId,
         reporterUserId: reporterUserId,
         category: category,
         description: description,
         photoUrl: photoUrl,
         latitude: latitude,
         longitude: longitude,
         status: status,
         officialNote: officialNote,
         exifStrippedConfirmed: exifStrippedConfirmed,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DamageReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DamageReport copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? reporterUserId,
    _immgi2hj.DamageCategory? category,
    String? description,
    Object? photoUrl = _Undefined,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    _i24eaclj.DamageReportStatus? status,
    Object? officialNote = _Undefined,
    bool? exifStrippedConfirmed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DamageReport(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      reporterUserId: reporterUserId ?? this.reporterUserId,
      category: category ?? this.category,
      description: description ?? this.description,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      status: status ?? this.status,
      officialNote: officialNote is String? ? officialNote : this.officialNote,
      exifStrippedConfirmed:
          exifStrippedConfirmed ?? this.exifStrippedConfirmed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DamageReportUpdateTable extends _is.UpdateTable<DamageReportTable> {
  DamageReportUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<String, String> reporterUserId(String value) =>
      _is.ColumnValue(
        table.reporterUserId,
        value,
      );

  _is.ColumnValue<_immgi2hj.DamageCategory, _immgi2hj.DamageCategory> category(
    _immgi2hj.DamageCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> photoUrl(String? value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<double, double> latitude(double? value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double? value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<_i24eaclj.DamageReportStatus, _i24eaclj.DamageReportStatus>
  status(_i24eaclj.DamageReportStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> officialNote(String? value) =>
      _is.ColumnValue(
        table.officialNote,
        value,
      );

  _is.ColumnValue<bool, bool> exifStrippedConfirmed(bool value) =>
      _is.ColumnValue(
        table.exifStrippedConfirmed,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class DamageReportTable extends _is.Table<int?> {
  DamageReportTable({super.tableRelation}) : super(tableName: 'damage_report') {
    updateTable = DamageReportUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    reporterUserId = _is.ColumnString(
      'reporterUserId',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    photoUrl = _is.ColumnString(
      'photoUrl',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    officialNote = _is.ColumnString(
      'officialNote',
      this,
    );
    exifStrippedConfirmed = _is.ColumnBool(
      'exifStrippedConfirmed',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final DamageReportUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnString reporterUserId;

  late final _is.ColumnEnum<_immgi2hj.DamageCategory> category;

  late final _is.ColumnString description;

  late final _is.ColumnString photoUrl;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnEnum<_i24eaclj.DamageReportStatus> status;

  late final _is.ColumnString officialNote;

  late final _is.ColumnBool exifStrippedConfirmed;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    reporterUserId,
    category,
    description,
    photoUrl,
    latitude,
    longitude,
    status,
    officialNote,
    exifStrippedConfirmed,
    createdAt,
    updatedAt,
  ];
}

class DamageReportInclude extends _is.IncludeObject {
  DamageReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DamageReport.t;
}

class DamageReportIncludeList extends _is.IncludeList {
  DamageReportIncludeList._({
    _is.WhereExpressionBuilder<DamageReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DamageReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DamageReport.t;
}

class DamageReportRepository {
  const DamageReportRepository._();

  /// Returns a list of [DamageReport]s matching the given query parameters.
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
  Future<List<DamageReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DamageReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DamageReportTable>? orderBy,
    _is.OrderByListBuilder<DamageReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DamageReport>(
      where: where?.call(DamageReport.t),
      orderBy: orderBy?.call(DamageReport.t),
      orderByList: orderByList?.call(DamageReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DamageReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DamageReport.t`.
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
  _ida.Stream<List<DamageReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DamageReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DamageReportTable>? orderBy,
    _is.OrderByListBuilder<DamageReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DamageReport>(
      where: where?.call(DamageReport.t),
      orderBy: orderBy?.call(DamageReport.t),
      orderByList: orderByList?.call(DamageReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DamageReport] matching the given query parameters.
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
  Future<DamageReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DamageReportTable>? where,
    int? offset,
    _is.OrderByBuilder<DamageReportTable>? orderBy,
    _is.OrderByListBuilder<DamageReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DamageReport>(
      where: where?.call(DamageReport.t),
      orderBy: orderBy?.call(DamageReport.t),
      orderByList: orderByList?.call(DamageReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DamageReport] by its [id] or null if no such row exists.
  Future<DamageReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DamageReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DamageReport]s in the list and returns the inserted rows.
  ///
  /// The returned [DamageReport]s will have their `id` fields set.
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
  Future<List<DamageReport>> insert(
    _is.DatabaseSession session,
    List<DamageReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DamageReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DamageReport] and returns the inserted row.
  ///
  /// The returned [DamageReport] will have its `id` field set.
  Future<DamageReport> insertRow(
    _is.DatabaseSession session,
    DamageReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DamageReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DamageReport]s in the list and returns the resulting rows.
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
  /// The returned [DamageReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DamageReport>> upsert(
    _is.DatabaseSession session,
    List<DamageReport> rows, {
    required _is.ColumnSelections<DamageReportTable> conflictColumns,
    _is.ColumnSelections<DamageReportTable>? updateColumns,
    _is.WhereExpressionBuilder<DamageReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DamageReport>(
      rows,
      conflictColumns: conflictColumns(DamageReport.t),
      updateColumns: updateColumns?.call(DamageReport.t),
      updateWhere: updateWhere?.call(DamageReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DamageReport] and returns the resulting row.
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
  /// The returned [DamageReport] will have its `id` field set.
  Future<DamageReport?> upsertRow(
    _is.DatabaseSession session,
    DamageReport row, {
    required _is.ColumnSelections<DamageReportTable> conflictColumns,
    _is.ColumnSelections<DamageReportTable>? updateColumns,
    _is.WhereExpressionBuilder<DamageReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DamageReport>(
      row,
      conflictColumns: conflictColumns(DamageReport.t),
      updateColumns: updateColumns?.call(DamageReport.t),
      updateWhere: updateWhere?.call(DamageReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [DamageReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DamageReport>> update(
    _is.DatabaseSession session,
    List<DamageReport> rows, {
    _is.ColumnSelections<DamageReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DamageReport>(
      rows,
      columns: columns?.call(DamageReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DamageReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DamageReport> updateRow(
    _is.DatabaseSession session,
    DamageReport row, {
    _is.ColumnSelections<DamageReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DamageReport>(
      row,
      columns: columns?.call(DamageReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DamageReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DamageReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DamageReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DamageReport>(
      id,
      columnValues: columnValues(DamageReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DamageReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DamageReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DamageReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DamageReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DamageReportTable>? orderBy,
    _is.OrderByListBuilder<DamageReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DamageReport>(
      columnValues: columnValues(DamageReport.t.updateTable),
      where: where(DamageReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DamageReport.t),
      orderByList: orderByList?.call(DamageReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DamageReport]s in the list and returns the deleted rows.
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
  Future<List<DamageReport>> delete(
    _is.DatabaseSession session,
    List<DamageReport> rows, {
    _is.OrderByBuilder<DamageReportTable>? orderBy,
    _is.OrderByListBuilder<DamageReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DamageReport>(
      rows,
      orderBy: orderBy?.call(DamageReport.t),
      orderByList: orderByList?.call(DamageReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DamageReport].
  Future<DamageReport> deleteRow(
    _is.DatabaseSession session,
    DamageReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DamageReport>(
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
  Future<List<DamageReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DamageReportTable> where,
    _is.OrderByBuilder<DamageReportTable>? orderBy,
    _is.OrderByListBuilder<DamageReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DamageReport>(
      where: where(DamageReport.t),
      orderBy: orderBy?.call(DamageReport.t),
      orderByList: orderByList?.call(DamageReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DamageReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DamageReport>(
      where: where?.call(DamageReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DamageReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DamageReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DamageReport>(
      where: where(DamageReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
