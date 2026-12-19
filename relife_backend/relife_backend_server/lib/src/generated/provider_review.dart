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

abstract class ProviderReview
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProviderReview._({
    this.id,
    required this.connectionId,
    required this.listingId,
    required this.reviewerId,
    required this.revieweeId,
    required this.rating,
    required this.feedback,
    required this.createdAt,
  });

  factory ProviderReview({
    int? id,
    required int connectionId,
    required int listingId,
    required int reviewerId,
    required int revieweeId,
    required int rating,
    required String feedback,
    required DateTime createdAt,
  }) = _ProviderReviewImpl;

  factory ProviderReview.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProviderReview(
      id: jsonSerialization['id'] as int?,
      connectionId: jsonSerialization['connectionId'] as int,
      listingId: jsonSerialization['listingId'] as int,
      reviewerId: jsonSerialization['reviewerId'] as int,
      revieweeId: jsonSerialization['revieweeId'] as int,
      rating: jsonSerialization['rating'] as int,
      feedback: jsonSerialization['feedback'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ProviderReviewTable();

  static const db = ProviderReviewRepository._();

  @override
  int? id;

  int connectionId;

  int listingId;

  int reviewerId;

  int revieweeId;

  int rating;

  String feedback;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProviderReview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProviderReview copyWith({
    int? id,
    int? connectionId,
    int? listingId,
    int? reviewerId,
    int? revieweeId,
    int? rating,
    String? feedback,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProviderReview',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'listingId': listingId,
      'reviewerId': reviewerId,
      'revieweeId': revieweeId,
      'rating': rating,
      'feedback': feedback,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProviderReview',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'listingId': listingId,
      'reviewerId': reviewerId,
      'revieweeId': revieweeId,
      'rating': rating,
      'feedback': feedback,
      'createdAt': createdAt.toJson(),
    };
  }

  static ProviderReviewInclude include() {
    return ProviderReviewInclude._();
  }

  static ProviderReviewIncludeList includeList({
    _is.WhereExpressionBuilder<ProviderReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderReviewTable>? orderBy,
    _is.OrderByListBuilder<ProviderReviewTable>? orderByList,
    ProviderReviewInclude? include,
  }) {
    return ProviderReviewIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProviderReview.t),
      orderByList: orderByList?.call(ProviderReview.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProviderReviewImpl extends ProviderReview {
  _ProviderReviewImpl({
    int? id,
    required int connectionId,
    required int listingId,
    required int reviewerId,
    required int revieweeId,
    required int rating,
    required String feedback,
    required DateTime createdAt,
  }) : super._(
         id: id,
         connectionId: connectionId,
         listingId: listingId,
         reviewerId: reviewerId,
         revieweeId: revieweeId,
         rating: rating,
         feedback: feedback,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProviderReview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProviderReview copyWith({
    Object? id = _Undefined,
    int? connectionId,
    int? listingId,
    int? reviewerId,
    int? revieweeId,
    int? rating,
    String? feedback,
    DateTime? createdAt,
  }) {
    return ProviderReview(
      id: id is int? ? id : this.id,
      connectionId: connectionId ?? this.connectionId,
      listingId: listingId ?? this.listingId,
      reviewerId: reviewerId ?? this.reviewerId,
      revieweeId: revieweeId ?? this.revieweeId,
      rating: rating ?? this.rating,
      feedback: feedback ?? this.feedback,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ProviderReviewUpdateTable extends _is.UpdateTable<ProviderReviewTable> {
  ProviderReviewUpdateTable(super.table);

  _is.ColumnValue<int, int> connectionId(int value) => _is.ColumnValue(
    table.connectionId,
    value,
  );

  _is.ColumnValue<int, int> listingId(int value) => _is.ColumnValue(
    table.listingId,
    value,
  );

  _is.ColumnValue<int, int> reviewerId(int value) => _is.ColumnValue(
    table.reviewerId,
    value,
  );

  _is.ColumnValue<int, int> revieweeId(int value) => _is.ColumnValue(
    table.revieweeId,
    value,
  );

  _is.ColumnValue<int, int> rating(int value) => _is.ColumnValue(
    table.rating,
    value,
  );

  _is.ColumnValue<String, String> feedback(String value) => _is.ColumnValue(
    table.feedback,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProviderReviewTable extends _is.Table<int?> {
  ProviderReviewTable({super.tableRelation})
    : super(tableName: 'provider_review') {
    updateTable = ProviderReviewUpdateTable(this);
    connectionId = _is.ColumnInt(
      'connectionId',
      this,
    );
    listingId = _is.ColumnInt(
      'listingId',
      this,
    );
    reviewerId = _is.ColumnInt(
      'reviewerId',
      this,
    );
    revieweeId = _is.ColumnInt(
      'revieweeId',
      this,
    );
    rating = _is.ColumnInt(
      'rating',
      this,
    );
    feedback = _is.ColumnString(
      'feedback',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ProviderReviewUpdateTable updateTable;

  late final _is.ColumnInt connectionId;

  late final _is.ColumnInt listingId;

  late final _is.ColumnInt reviewerId;

  late final _is.ColumnInt revieweeId;

  late final _is.ColumnInt rating;

  late final _is.ColumnString feedback;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    connectionId,
    listingId,
    reviewerId,
    revieweeId,
    rating,
    feedback,
    createdAt,
  ];
}

class ProviderReviewInclude extends _is.IncludeObject {
  ProviderReviewInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProviderReview.t;
}

class ProviderReviewIncludeList extends _is.IncludeList {
  ProviderReviewIncludeList._({
    _is.WhereExpressionBuilder<ProviderReviewTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProviderReview.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProviderReview.t;
}

class ProviderReviewRepository {
  const ProviderReviewRepository._();

  /// Returns a list of [ProviderReview]s matching the given query parameters.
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
  Future<List<ProviderReview>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderReviewTable>? orderBy,
    _is.OrderByListBuilder<ProviderReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProviderReview>(
      where: where?.call(ProviderReview.t),
      orderBy: orderBy?.call(ProviderReview.t),
      orderByList: orderByList?.call(ProviderReview.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProviderReview]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProviderReview.t`.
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
  _ida.Stream<List<ProviderReview>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderReviewTable>? orderBy,
    _is.OrderByListBuilder<ProviderReviewTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProviderReview>(
      where: where?.call(ProviderReview.t),
      orderBy: orderBy?.call(ProviderReview.t),
      orderByList: orderByList?.call(ProviderReview.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProviderReview] matching the given query parameters.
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
  Future<ProviderReview?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderReviewTable>? where,
    int? offset,
    _is.OrderByBuilder<ProviderReviewTable>? orderBy,
    _is.OrderByListBuilder<ProviderReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProviderReview>(
      where: where?.call(ProviderReview.t),
      orderBy: orderBy?.call(ProviderReview.t),
      orderByList: orderByList?.call(ProviderReview.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProviderReview] by its [id] or null if no such row exists.
  Future<ProviderReview?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProviderReview>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProviderReview]s in the list and returns the inserted rows.
  ///
  /// The returned [ProviderReview]s will have their `id` fields set.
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
  Future<List<ProviderReview>> insert(
    _is.DatabaseSession session,
    List<ProviderReview> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProviderReview>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProviderReview] and returns the inserted row.
  ///
  /// The returned [ProviderReview] will have its `id` field set.
  Future<ProviderReview> insertRow(
    _is.DatabaseSession session,
    ProviderReview row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProviderReview>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProviderReview]s in the list and returns the resulting rows.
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
  /// The returned [ProviderReview]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProviderReview>> upsert(
    _is.DatabaseSession session,
    List<ProviderReview> rows, {
    required _is.ColumnSelections<ProviderReviewTable> conflictColumns,
    _is.ColumnSelections<ProviderReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<ProviderReviewTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProviderReview>(
      rows,
      conflictColumns: conflictColumns(ProviderReview.t),
      updateColumns: updateColumns?.call(ProviderReview.t),
      updateWhere: updateWhere?.call(ProviderReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProviderReview] and returns the resulting row.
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
  /// The returned [ProviderReview] will have its `id` field set.
  Future<ProviderReview?> upsertRow(
    _is.DatabaseSession session,
    ProviderReview row, {
    required _is.ColumnSelections<ProviderReviewTable> conflictColumns,
    _is.ColumnSelections<ProviderReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<ProviderReviewTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProviderReview>(
      row,
      conflictColumns: conflictColumns(ProviderReview.t),
      updateColumns: updateColumns?.call(ProviderReview.t),
      updateWhere: updateWhere?.call(ProviderReview.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProviderReview]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProviderReview>> update(
    _is.DatabaseSession session,
    List<ProviderReview> rows, {
    _is.ColumnSelections<ProviderReviewTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProviderReview>(
      rows,
      columns: columns?.call(ProviderReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProviderReview]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProviderReview> updateRow(
    _is.DatabaseSession session,
    ProviderReview row, {
    _is.ColumnSelections<ProviderReviewTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProviderReview>(
      row,
      columns: columns?.call(ProviderReview.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProviderReview] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProviderReview?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProviderReviewUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProviderReview>(
      id,
      columnValues: columnValues(ProviderReview.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProviderReview]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProviderReview>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProviderReviewUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProviderReviewTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderReviewTable>? orderBy,
    _is.OrderByListBuilder<ProviderReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProviderReview>(
      columnValues: columnValues(ProviderReview.t.updateTable),
      where: where(ProviderReview.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProviderReview.t),
      orderByList: orderByList?.call(ProviderReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProviderReview]s in the list and returns the deleted rows.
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
  Future<List<ProviderReview>> delete(
    _is.DatabaseSession session,
    List<ProviderReview> rows, {
    _is.OrderByBuilder<ProviderReviewTable>? orderBy,
    _is.OrderByListBuilder<ProviderReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProviderReview>(
      rows,
      orderBy: orderBy?.call(ProviderReview.t),
      orderByList: orderByList?.call(ProviderReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProviderReview].
  Future<ProviderReview> deleteRow(
    _is.DatabaseSession session,
    ProviderReview row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProviderReview>(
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
  Future<List<ProviderReview>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProviderReviewTable> where,
    _is.OrderByBuilder<ProviderReviewTable>? orderBy,
    _is.OrderByListBuilder<ProviderReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProviderReview>(
      where: where(ProviderReview.t),
      orderBy: orderBy?.call(ProviderReview.t),
      orderByList: orderByList?.call(ProviderReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderReviewTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProviderReview>(
      where: where?.call(ProviderReview.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProviderReview] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProviderReviewTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProviderReview>(
      where: where(ProviderReview.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
