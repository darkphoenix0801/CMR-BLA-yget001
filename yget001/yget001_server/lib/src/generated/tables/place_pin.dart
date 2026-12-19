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
import '../enums/moderation_status.dart' as _i1ajlhse;
import '../enums/place_pin_source_type.dart' as _iyc1f9s1;

abstract class PlacePin
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PlacePin._({
    this.id,
    required this.creatorUserId,
    required this.name,
    required this.category,
    required this.description,
    this.approximateEra,
    this.accessNotes,
    this.photoUrl,
    required this.latitude,
    required this.longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    this.osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) : sourceType = sourceType ?? _iyc1f9s1.PlacePinSourceType.community,
       moderationStatus =
           moderationStatus ?? _i1ajlhse.ModerationStatus.pending,
       reportCount = reportCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory PlacePin({
    int? id,
    required String creatorUserId,
    required String name,
    required String category,
    required String description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    required double latitude,
    required double longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    String? osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) = _PlacePinImpl;

  factory PlacePin.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlacePin(
      id: jsonSerialization['id'] as int?,
      creatorUserId: jsonSerialization['creatorUserId'] as String,
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String,
      description: jsonSerialization['description'] as String,
      approximateEra: jsonSerialization['approximateEra'] as String?,
      accessNotes: jsonSerialization['accessNotes'] as String?,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      sourceType: jsonSerialization['sourceType'] == null
          ? null
          : _iyc1f9s1.PlacePinSourceType.fromJson(
              (jsonSerialization['sourceType'] as String),
            ),
      osmId: jsonSerialization['osmId'] as String?,
      moderationStatus: jsonSerialization['moderationStatus'] == null
          ? null
          : _i1ajlhse.ModerationStatus.fromJson(
              (jsonSerialization['moderationStatus'] as String),
            ),
      reportCount: jsonSerialization['reportCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = PlacePinTable();

  static const db = PlacePinRepository._();

  @override
  int? id;

  String creatorUserId;

  String name;

  String category;

  String description;

  String? approximateEra;

  String? accessNotes;

  String? photoUrl;

  double latitude;

  double longitude;

  _iyc1f9s1.PlacePinSourceType sourceType;

  String? osmId;

  _i1ajlhse.ModerationStatus moderationStatus;

  int reportCount;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PlacePin]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlacePin copyWith({
    int? id,
    String? creatorUserId,
    String? name,
    String? category,
    String? description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    double? latitude,
    double? longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    String? osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlacePin',
      if (id != null) 'id': id,
      'creatorUserId': creatorUserId,
      'name': name,
      'category': category,
      'description': description,
      if (approximateEra != null) 'approximateEra': approximateEra,
      if (accessNotes != null) 'accessNotes': accessNotes,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'latitude': latitude,
      'longitude': longitude,
      'sourceType': sourceType.toJson(),
      if (osmId != null) 'osmId': osmId,
      'moderationStatus': moderationStatus.toJson(),
      'reportCount': reportCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlacePin',
      if (id != null) 'id': id,
      'creatorUserId': creatorUserId,
      'name': name,
      'category': category,
      'description': description,
      if (approximateEra != null) 'approximateEra': approximateEra,
      if (accessNotes != null) 'accessNotes': accessNotes,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'latitude': latitude,
      'longitude': longitude,
      'sourceType': sourceType.toJson(),
      if (osmId != null) 'osmId': osmId,
      'moderationStatus': moderationStatus.toJson(),
      'reportCount': reportCount,
      'createdAt': createdAt.toJson(),
    };
  }

  static PlacePinInclude include() {
    return PlacePinInclude._();
  }

  static PlacePinIncludeList includeList({
    _is.WhereExpressionBuilder<PlacePinTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlacePinTable>? orderBy,
    _is.OrderByListBuilder<PlacePinTable>? orderByList,
    PlacePinInclude? include,
  }) {
    return PlacePinIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlacePin.t),
      orderByList: orderByList?.call(PlacePin.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlacePinImpl extends PlacePin {
  _PlacePinImpl({
    int? id,
    required String creatorUserId,
    required String name,
    required String category,
    required String description,
    String? approximateEra,
    String? accessNotes,
    String? photoUrl,
    required double latitude,
    required double longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    String? osmId,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) : super._(
         id: id,
         creatorUserId: creatorUserId,
         name: name,
         category: category,
         description: description,
         approximateEra: approximateEra,
         accessNotes: accessNotes,
         photoUrl: photoUrl,
         latitude: latitude,
         longitude: longitude,
         sourceType: sourceType,
         osmId: osmId,
         moderationStatus: moderationStatus,
         reportCount: reportCount,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PlacePin]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlacePin copyWith({
    Object? id = _Undefined,
    String? creatorUserId,
    String? name,
    String? category,
    String? description,
    Object? approximateEra = _Undefined,
    Object? accessNotes = _Undefined,
    Object? photoUrl = _Undefined,
    double? latitude,
    double? longitude,
    _iyc1f9s1.PlacePinSourceType? sourceType,
    Object? osmId = _Undefined,
    _i1ajlhse.ModerationStatus? moderationStatus,
    int? reportCount,
    DateTime? createdAt,
  }) {
    return PlacePin(
      id: id is int? ? id : this.id,
      creatorUserId: creatorUserId ?? this.creatorUserId,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      approximateEra: approximateEra is String?
          ? approximateEra
          : this.approximateEra,
      accessNotes: accessNotes is String? ? accessNotes : this.accessNotes,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      sourceType: sourceType ?? this.sourceType,
      osmId: osmId is String? ? osmId : this.osmId,
      moderationStatus: moderationStatus ?? this.moderationStatus,
      reportCount: reportCount ?? this.reportCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PlacePinUpdateTable extends _is.UpdateTable<PlacePinTable> {
  PlacePinUpdateTable(super.table);

  _is.ColumnValue<String, String> creatorUserId(String value) =>
      _is.ColumnValue(
        table.creatorUserId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> approximateEra(String? value) =>
      _is.ColumnValue(
        table.approximateEra,
        value,
      );

  _is.ColumnValue<String, String> accessNotes(String? value) => _is.ColumnValue(
    table.accessNotes,
    value,
  );

  _is.ColumnValue<String, String> photoUrl(String? value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<_iyc1f9s1.PlacePinSourceType, _iyc1f9s1.PlacePinSourceType>
  sourceType(_iyc1f9s1.PlacePinSourceType value) => _is.ColumnValue(
    table.sourceType,
    value,
  );

  _is.ColumnValue<String, String> osmId(String? value) => _is.ColumnValue(
    table.osmId,
    value,
  );

  _is.ColumnValue<_i1ajlhse.ModerationStatus, _i1ajlhse.ModerationStatus>
  moderationStatus(_i1ajlhse.ModerationStatus value) => _is.ColumnValue(
    table.moderationStatus,
    value,
  );

  _is.ColumnValue<int, int> reportCount(int value) => _is.ColumnValue(
    table.reportCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PlacePinTable extends _is.Table<int?> {
  PlacePinTable({super.tableRelation}) : super(tableName: 'place_pin') {
    updateTable = PlacePinUpdateTable(this);
    creatorUserId = _is.ColumnString(
      'creatorUserId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    approximateEra = _is.ColumnString(
      'approximateEra',
      this,
    );
    accessNotes = _is.ColumnString(
      'accessNotes',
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
    sourceType = _is.ColumnEnum(
      'sourceType',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    osmId = _is.ColumnString(
      'osmId',
      this,
    );
    moderationStatus = _is.ColumnEnum(
      'moderationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    reportCount = _is.ColumnInt(
      'reportCount',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final PlacePinUpdateTable updateTable;

  late final _is.ColumnString creatorUserId;

  late final _is.ColumnString name;

  late final _is.ColumnString category;

  late final _is.ColumnString description;

  late final _is.ColumnString approximateEra;

  late final _is.ColumnString accessNotes;

  late final _is.ColumnString photoUrl;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnEnum<_iyc1f9s1.PlacePinSourceType> sourceType;

  late final _is.ColumnString osmId;

  late final _is.ColumnEnum<_i1ajlhse.ModerationStatus> moderationStatus;

  late final _is.ColumnInt reportCount;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    creatorUserId,
    name,
    category,
    description,
    approximateEra,
    accessNotes,
    photoUrl,
    latitude,
    longitude,
    sourceType,
    osmId,
    moderationStatus,
    reportCount,
    createdAt,
  ];
}

class PlacePinInclude extends _is.IncludeObject {
  PlacePinInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PlacePin.t;
}

class PlacePinIncludeList extends _is.IncludeList {
  PlacePinIncludeList._({
    _is.WhereExpressionBuilder<PlacePinTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlacePin.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PlacePin.t;
}

class PlacePinRepository {
  const PlacePinRepository._();

  /// Returns a list of [PlacePin]s matching the given query parameters.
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
  Future<List<PlacePin>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlacePinTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlacePinTable>? orderBy,
    _is.OrderByListBuilder<PlacePinTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlacePin>(
      where: where?.call(PlacePin.t),
      orderBy: orderBy?.call(PlacePin.t),
      orderByList: orderByList?.call(PlacePin.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PlacePin]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PlacePin.t`.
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
  _ida.Stream<List<PlacePin>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlacePinTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlacePinTable>? orderBy,
    _is.OrderByListBuilder<PlacePinTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PlacePin>(
      where: where?.call(PlacePin.t),
      orderBy: orderBy?.call(PlacePin.t),
      orderByList: orderByList?.call(PlacePin.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PlacePin] matching the given query parameters.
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
  Future<PlacePin?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlacePinTable>? where,
    int? offset,
    _is.OrderByBuilder<PlacePinTable>? orderBy,
    _is.OrderByListBuilder<PlacePinTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlacePin>(
      where: where?.call(PlacePin.t),
      orderBy: orderBy?.call(PlacePin.t),
      orderByList: orderByList?.call(PlacePin.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlacePin] by its [id] or null if no such row exists.
  Future<PlacePin?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlacePin>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlacePin]s in the list and returns the inserted rows.
  ///
  /// The returned [PlacePin]s will have their `id` fields set.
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
  Future<List<PlacePin>> insert(
    _is.DatabaseSession session,
    List<PlacePin> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PlacePin>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PlacePin] and returns the inserted row.
  ///
  /// The returned [PlacePin] will have its `id` field set.
  Future<PlacePin> insertRow(
    _is.DatabaseSession session,
    PlacePin row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlacePin>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PlacePin]s in the list and returns the resulting rows.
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
  /// The returned [PlacePin]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlacePin>> upsert(
    _is.DatabaseSession session,
    List<PlacePin> rows, {
    required _is.ColumnSelections<PlacePinTable> conflictColumns,
    _is.ColumnSelections<PlacePinTable>? updateColumns,
    _is.WhereExpressionBuilder<PlacePinTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PlacePin>(
      rows,
      conflictColumns: conflictColumns(PlacePin.t),
      updateColumns: updateColumns?.call(PlacePin.t),
      updateWhere: updateWhere?.call(PlacePin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PlacePin] and returns the resulting row.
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
  /// The returned [PlacePin] will have its `id` field set.
  Future<PlacePin?> upsertRow(
    _is.DatabaseSession session,
    PlacePin row, {
    required _is.ColumnSelections<PlacePinTable> conflictColumns,
    _is.ColumnSelections<PlacePinTable>? updateColumns,
    _is.WhereExpressionBuilder<PlacePinTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PlacePin>(
      row,
      conflictColumns: conflictColumns(PlacePin.t),
      updateColumns: updateColumns?.call(PlacePin.t),
      updateWhere: updateWhere?.call(PlacePin.t),
      transaction: transaction,
    );
  }

  /// Updates all [PlacePin]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlacePin>> update(
    _is.DatabaseSession session,
    List<PlacePin> rows, {
    _is.ColumnSelections<PlacePinTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PlacePin>(
      rows,
      columns: columns?.call(PlacePin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PlacePin]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlacePin> updateRow(
    _is.DatabaseSession session,
    PlacePin row, {
    _is.ColumnSelections<PlacePinTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlacePin>(
      row,
      columns: columns?.call(PlacePin.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlacePin] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlacePin?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlacePinUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PlacePin>(
      id,
      columnValues: columnValues(PlacePin.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlacePin]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlacePin>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlacePinUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlacePinTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlacePinTable>? orderBy,
    _is.OrderByListBuilder<PlacePinTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PlacePin>(
      columnValues: columnValues(PlacePin.t.updateTable),
      where: where(PlacePin.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlacePin.t),
      orderByList: orderByList?.call(PlacePin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PlacePin]s in the list and returns the deleted rows.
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
  Future<List<PlacePin>> delete(
    _is.DatabaseSession session,
    List<PlacePin> rows, {
    _is.OrderByBuilder<PlacePinTable>? orderBy,
    _is.OrderByListBuilder<PlacePinTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PlacePin>(
      rows,
      orderBy: orderBy?.call(PlacePin.t),
      orderByList: orderByList?.call(PlacePin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PlacePin].
  Future<PlacePin> deleteRow(
    _is.DatabaseSession session,
    PlacePin row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlacePin>(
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
  Future<List<PlacePin>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlacePinTable> where,
    _is.OrderByBuilder<PlacePinTable>? orderBy,
    _is.OrderByListBuilder<PlacePinTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PlacePin>(
      where: where(PlacePin.t),
      orderBy: orderBy?.call(PlacePin.t),
      orderByList: orderByList?.call(PlacePin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlacePinTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PlacePin>(
      where: where?.call(PlacePin.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlacePin] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlacePinTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlacePin>(
      where: where(PlacePin.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
