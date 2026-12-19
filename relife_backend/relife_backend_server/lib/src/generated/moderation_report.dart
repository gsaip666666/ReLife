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

abstract class ModerationReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ModerationReport._({
    this.id,
    required this.reporterId,
    this.targetUserId,
    this.targetListingId,
    required this.reason,
    required this.details,
    required this.status,
    this.resolutionNote,
    this.resolvedByUserId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ModerationReport({
    int? id,
    required int reporterId,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
    required String status,
    String? resolutionNote,
    int? resolvedByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ModerationReportImpl;

  factory ModerationReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationReport(
      id: jsonSerialization['id'] as int?,
      reporterId: jsonSerialization['reporterId'] as int,
      targetUserId: jsonSerialization['targetUserId'] as int?,
      targetListingId: jsonSerialization['targetListingId'] as int?,
      reason: jsonSerialization['reason'] as String,
      details: jsonSerialization['details'] as String,
      status: jsonSerialization['status'] as String,
      resolutionNote: jsonSerialization['resolutionNote'] as String?,
      resolvedByUserId: jsonSerialization['resolvedByUserId'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ModerationReportTable();

  static const db = ModerationReportRepository._();

  @override
  int? id;

  int reporterId;

  int? targetUserId;

  int? targetListingId;

  String reason;

  String details;

  String status;

  String? resolutionNote;

  int? resolvedByUserId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ModerationReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ModerationReport copyWith({
    int? id,
    int? reporterId,
    int? targetUserId,
    int? targetListingId,
    String? reason,
    String? details,
    String? status,
    String? resolutionNote,
    int? resolvedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationReport',
      if (id != null) 'id': id,
      'reporterId': reporterId,
      if (targetUserId != null) 'targetUserId': targetUserId,
      if (targetListingId != null) 'targetListingId': targetListingId,
      'reason': reason,
      'details': details,
      'status': status,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationReport',
      if (id != null) 'id': id,
      'reporterId': reporterId,
      if (targetUserId != null) 'targetUserId': targetUserId,
      if (targetListingId != null) 'targetListingId': targetListingId,
      'reason': reason,
      'details': details,
      'status': status,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ModerationReportInclude include() {
    return ModerationReportInclude._();
  }

  static ModerationReportIncludeList includeList({
    _is.WhereExpressionBuilder<ModerationReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationReportTable>? orderBy,
    _is.OrderByListBuilder<ModerationReportTable>? orderByList,
    ModerationReportInclude? include,
  }) {
    return ModerationReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationReport.t),
      orderByList: orderByList?.call(ModerationReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationReportImpl extends ModerationReport {
  _ModerationReportImpl({
    int? id,
    required int reporterId,
    int? targetUserId,
    int? targetListingId,
    required String reason,
    required String details,
    required String status,
    String? resolutionNote,
    int? resolvedByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         reporterId: reporterId,
         targetUserId: targetUserId,
         targetListingId: targetListingId,
         reason: reason,
         details: details,
         status: status,
         resolutionNote: resolutionNote,
         resolvedByUserId: resolvedByUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ModerationReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ModerationReport copyWith({
    Object? id = _Undefined,
    int? reporterId,
    Object? targetUserId = _Undefined,
    Object? targetListingId = _Undefined,
    String? reason,
    String? details,
    String? status,
    Object? resolutionNote = _Undefined,
    Object? resolvedByUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ModerationReport(
      id: id is int? ? id : this.id,
      reporterId: reporterId ?? this.reporterId,
      targetUserId: targetUserId is int? ? targetUserId : this.targetUserId,
      targetListingId: targetListingId is int?
          ? targetListingId
          : this.targetListingId,
      reason: reason ?? this.reason,
      details: details ?? this.details,
      status: status ?? this.status,
      resolutionNote: resolutionNote is String?
          ? resolutionNote
          : this.resolutionNote,
      resolvedByUserId: resolvedByUserId is int?
          ? resolvedByUserId
          : this.resolvedByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ModerationReportUpdateTable
    extends _is.UpdateTable<ModerationReportTable> {
  ModerationReportUpdateTable(super.table);

  _is.ColumnValue<int, int> reporterId(int value) => _is.ColumnValue(
    table.reporterId,
    value,
  );

  _is.ColumnValue<int, int> targetUserId(int? value) => _is.ColumnValue(
    table.targetUserId,
    value,
  );

  _is.ColumnValue<int, int> targetListingId(int? value) => _is.ColumnValue(
    table.targetListingId,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> details(String value) => _is.ColumnValue(
    table.details,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> resolutionNote(String? value) =>
      _is.ColumnValue(
        table.resolutionNote,
        value,
      );

  _is.ColumnValue<int, int> resolvedByUserId(int? value) => _is.ColumnValue(
    table.resolvedByUserId,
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

class ModerationReportTable extends _is.Table<int?> {
  ModerationReportTable({super.tableRelation})
    : super(tableName: 'moderation_report') {
    updateTable = ModerationReportUpdateTable(this);
    reporterId = _is.ColumnInt(
      'reporterId',
      this,
    );
    targetUserId = _is.ColumnInt(
      'targetUserId',
      this,
    );
    targetListingId = _is.ColumnInt(
      'targetListingId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    details = _is.ColumnString(
      'details',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    resolutionNote = _is.ColumnString(
      'resolutionNote',
      this,
    );
    resolvedByUserId = _is.ColumnInt(
      'resolvedByUserId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final ModerationReportUpdateTable updateTable;

  late final _is.ColumnInt reporterId;

  late final _is.ColumnInt targetUserId;

  late final _is.ColumnInt targetListingId;

  late final _is.ColumnString reason;

  late final _is.ColumnString details;

  late final _is.ColumnString status;

  late final _is.ColumnString resolutionNote;

  late final _is.ColumnInt resolvedByUserId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    reporterId,
    targetUserId,
    targetListingId,
    reason,
    details,
    status,
    resolutionNote,
    resolvedByUserId,
    createdAt,
    updatedAt,
  ];
}

class ModerationReportInclude extends _is.IncludeObject {
  ModerationReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ModerationReport.t;
}

class ModerationReportIncludeList extends _is.IncludeList {
  ModerationReportIncludeList._({
    _is.WhereExpressionBuilder<ModerationReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ModerationReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ModerationReport.t;
}

class ModerationReportRepository {
  const ModerationReportRepository._();

  /// Returns a list of [ModerationReport]s matching the given query parameters.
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
  Future<List<ModerationReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationReportTable>? orderBy,
    _is.OrderByListBuilder<ModerationReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ModerationReport>(
      where: where?.call(ModerationReport.t),
      orderBy: orderBy?.call(ModerationReport.t),
      orderByList: orderByList?.call(ModerationReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ModerationReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ModerationReport.t`.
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
  _ida.Stream<List<ModerationReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationReportTable>? orderBy,
    _is.OrderByListBuilder<ModerationReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ModerationReport>(
      where: where?.call(ModerationReport.t),
      orderBy: orderBy?.call(ModerationReport.t),
      orderByList: orderByList?.call(ModerationReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ModerationReport] matching the given query parameters.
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
  Future<ModerationReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationReportTable>? where,
    int? offset,
    _is.OrderByBuilder<ModerationReportTable>? orderBy,
    _is.OrderByListBuilder<ModerationReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ModerationReport>(
      where: where?.call(ModerationReport.t),
      orderBy: orderBy?.call(ModerationReport.t),
      orderByList: orderByList?.call(ModerationReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ModerationReport] by its [id] or null if no such row exists.
  Future<ModerationReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ModerationReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ModerationReport]s in the list and returns the inserted rows.
  ///
  /// The returned [ModerationReport]s will have their `id` fields set.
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
  Future<List<ModerationReport>> insert(
    _is.DatabaseSession session,
    List<ModerationReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ModerationReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ModerationReport] and returns the inserted row.
  ///
  /// The returned [ModerationReport] will have its `id` field set.
  Future<ModerationReport> insertRow(
    _is.DatabaseSession session,
    ModerationReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ModerationReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ModerationReport]s in the list and returns the resulting rows.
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
  /// The returned [ModerationReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationReport>> upsert(
    _is.DatabaseSession session,
    List<ModerationReport> rows, {
    required _is.ColumnSelections<ModerationReportTable> conflictColumns,
    _is.ColumnSelections<ModerationReportTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ModerationReport>(
      rows,
      conflictColumns: conflictColumns(ModerationReport.t),
      updateColumns: updateColumns?.call(ModerationReport.t),
      updateWhere: updateWhere?.call(ModerationReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ModerationReport] and returns the resulting row.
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
  /// The returned [ModerationReport] will have its `id` field set.
  Future<ModerationReport?> upsertRow(
    _is.DatabaseSession session,
    ModerationReport row, {
    required _is.ColumnSelections<ModerationReportTable> conflictColumns,
    _is.ColumnSelections<ModerationReportTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ModerationReport>(
      row,
      conflictColumns: conflictColumns(ModerationReport.t),
      updateColumns: updateColumns?.call(ModerationReport.t),
      updateWhere: updateWhere?.call(ModerationReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationReport>> update(
    _is.DatabaseSession session,
    List<ModerationReport> rows, {
    _is.ColumnSelections<ModerationReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ModerationReport>(
      rows,
      columns: columns?.call(ModerationReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ModerationReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ModerationReport> updateRow(
    _is.DatabaseSession session,
    ModerationReport row, {
    _is.ColumnSelections<ModerationReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ModerationReport>(
      row,
      columns: columns?.call(ModerationReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ModerationReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ModerationReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ModerationReportUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ModerationReport>(
      id,
      columnValues: columnValues(ModerationReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ModerationReportUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ModerationReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationReportTable>? orderBy,
    _is.OrderByListBuilder<ModerationReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ModerationReport>(
      columnValues: columnValues(ModerationReport.t.updateTable),
      where: where(ModerationReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationReport.t),
      orderByList: orderByList?.call(ModerationReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ModerationReport]s in the list and returns the deleted rows.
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
  Future<List<ModerationReport>> delete(
    _is.DatabaseSession session,
    List<ModerationReport> rows, {
    _is.OrderByBuilder<ModerationReportTable>? orderBy,
    _is.OrderByListBuilder<ModerationReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ModerationReport>(
      rows,
      orderBy: orderBy?.call(ModerationReport.t),
      orderByList: orderByList?.call(ModerationReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ModerationReport].
  Future<ModerationReport> deleteRow(
    _is.DatabaseSession session,
    ModerationReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ModerationReport>(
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
  Future<List<ModerationReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationReportTable> where,
    _is.OrderByBuilder<ModerationReportTable>? orderBy,
    _is.OrderByListBuilder<ModerationReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ModerationReport>(
      where: where(ModerationReport.t),
      orderBy: orderBy?.call(ModerationReport.t),
      orderByList: orderByList?.call(ModerationReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ModerationReport>(
      where: where?.call(ModerationReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ModerationReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ModerationReport>(
      where: where(ModerationReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
