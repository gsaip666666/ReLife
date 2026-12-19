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

abstract class BlockedUser
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BlockedUser._({
    this.id,
    required this.blockerId,
    required this.blockedUserId,
    required this.createdAt,
  });

  factory BlockedUser({
    int? id,
    required int blockerId,
    required int blockedUserId,
    required DateTime createdAt,
  }) = _BlockedUserImpl;

  factory BlockedUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return BlockedUser(
      id: jsonSerialization['id'] as int?,
      blockerId: jsonSerialization['blockerId'] as int,
      blockedUserId: jsonSerialization['blockedUserId'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = BlockedUserTable();

  static const db = BlockedUserRepository._();

  @override
  int? id;

  int blockerId;

  int blockedUserId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BlockedUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BlockedUser copyWith({
    int? id,
    int? blockerId,
    int? blockedUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BlockedUser',
      if (id != null) 'id': id,
      'blockerId': blockerId,
      'blockedUserId': blockedUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BlockedUser',
      if (id != null) 'id': id,
      'blockerId': blockerId,
      'blockedUserId': blockedUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  static BlockedUserInclude include() {
    return BlockedUserInclude._();
  }

  static BlockedUserIncludeList includeList({
    _is.WhereExpressionBuilder<BlockedUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BlockedUserTable>? orderBy,
    _is.OrderByListBuilder<BlockedUserTable>? orderByList,
    BlockedUserInclude? include,
  }) {
    return BlockedUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BlockedUser.t),
      orderByList: orderByList?.call(BlockedUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BlockedUserImpl extends BlockedUser {
  _BlockedUserImpl({
    int? id,
    required int blockerId,
    required int blockedUserId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         blockerId: blockerId,
         blockedUserId: blockedUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BlockedUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BlockedUser copyWith({
    Object? id = _Undefined,
    int? blockerId,
    int? blockedUserId,
    DateTime? createdAt,
  }) {
    return BlockedUser(
      id: id is int? ? id : this.id,
      blockerId: blockerId ?? this.blockerId,
      blockedUserId: blockedUserId ?? this.blockedUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class BlockedUserUpdateTable extends _is.UpdateTable<BlockedUserTable> {
  BlockedUserUpdateTable(super.table);

  _is.ColumnValue<int, int> blockerId(int value) => _is.ColumnValue(
    table.blockerId,
    value,
  );

  _is.ColumnValue<int, int> blockedUserId(int value) => _is.ColumnValue(
    table.blockedUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class BlockedUserTable extends _is.Table<int?> {
  BlockedUserTable({super.tableRelation}) : super(tableName: 'blocked_user') {
    updateTable = BlockedUserUpdateTable(this);
    blockerId = _is.ColumnInt(
      'blockerId',
      this,
    );
    blockedUserId = _is.ColumnInt(
      'blockedUserId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final BlockedUserUpdateTable updateTable;

  late final _is.ColumnInt blockerId;

  late final _is.ColumnInt blockedUserId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    blockerId,
    blockedUserId,
    createdAt,
  ];
}

class BlockedUserInclude extends _is.IncludeObject {
  BlockedUserInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BlockedUser.t;
}

class BlockedUserIncludeList extends _is.IncludeList {
  BlockedUserIncludeList._({
    _is.WhereExpressionBuilder<BlockedUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BlockedUser.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BlockedUser.t;
}

class BlockedUserRepository {
  const BlockedUserRepository._();

  /// Returns a list of [BlockedUser]s matching the given query parameters.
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
  Future<List<BlockedUser>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BlockedUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BlockedUserTable>? orderBy,
    _is.OrderByListBuilder<BlockedUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BlockedUser>(
      where: where?.call(BlockedUser.t),
      orderBy: orderBy?.call(BlockedUser.t),
      orderByList: orderByList?.call(BlockedUser.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BlockedUser]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BlockedUser.t`.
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
  _ida.Stream<List<BlockedUser>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BlockedUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BlockedUserTable>? orderBy,
    _is.OrderByListBuilder<BlockedUserTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BlockedUser>(
      where: where?.call(BlockedUser.t),
      orderBy: orderBy?.call(BlockedUser.t),
      orderByList: orderByList?.call(BlockedUser.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BlockedUser] matching the given query parameters.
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
  Future<BlockedUser?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BlockedUserTable>? where,
    int? offset,
    _is.OrderByBuilder<BlockedUserTable>? orderBy,
    _is.OrderByListBuilder<BlockedUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BlockedUser>(
      where: where?.call(BlockedUser.t),
      orderBy: orderBy?.call(BlockedUser.t),
      orderByList: orderByList?.call(BlockedUser.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BlockedUser] by its [id] or null if no such row exists.
  Future<BlockedUser?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BlockedUser>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BlockedUser]s in the list and returns the inserted rows.
  ///
  /// The returned [BlockedUser]s will have their `id` fields set.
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
  Future<List<BlockedUser>> insert(
    _is.DatabaseSession session,
    List<BlockedUser> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BlockedUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BlockedUser] and returns the inserted row.
  ///
  /// The returned [BlockedUser] will have its `id` field set.
  Future<BlockedUser> insertRow(
    _is.DatabaseSession session,
    BlockedUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BlockedUser>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BlockedUser]s in the list and returns the resulting rows.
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
  /// The returned [BlockedUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BlockedUser>> upsert(
    _is.DatabaseSession session,
    List<BlockedUser> rows, {
    required _is.ColumnSelections<BlockedUserTable> conflictColumns,
    _is.ColumnSelections<BlockedUserTable>? updateColumns,
    _is.WhereExpressionBuilder<BlockedUserTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BlockedUser>(
      rows,
      conflictColumns: conflictColumns(BlockedUser.t),
      updateColumns: updateColumns?.call(BlockedUser.t),
      updateWhere: updateWhere?.call(BlockedUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BlockedUser] and returns the resulting row.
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
  /// The returned [BlockedUser] will have its `id` field set.
  Future<BlockedUser?> upsertRow(
    _is.DatabaseSession session,
    BlockedUser row, {
    required _is.ColumnSelections<BlockedUserTable> conflictColumns,
    _is.ColumnSelections<BlockedUserTable>? updateColumns,
    _is.WhereExpressionBuilder<BlockedUserTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BlockedUser>(
      row,
      conflictColumns: conflictColumns(BlockedUser.t),
      updateColumns: updateColumns?.call(BlockedUser.t),
      updateWhere: updateWhere?.call(BlockedUser.t),
      transaction: transaction,
    );
  }

  /// Updates all [BlockedUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BlockedUser>> update(
    _is.DatabaseSession session,
    List<BlockedUser> rows, {
    _is.ColumnSelections<BlockedUserTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BlockedUser>(
      rows,
      columns: columns?.call(BlockedUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BlockedUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BlockedUser> updateRow(
    _is.DatabaseSession session,
    BlockedUser row, {
    _is.ColumnSelections<BlockedUserTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BlockedUser>(
      row,
      columns: columns?.call(BlockedUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BlockedUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BlockedUser?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BlockedUserUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BlockedUser>(
      id,
      columnValues: columnValues(BlockedUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BlockedUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BlockedUser>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BlockedUserUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BlockedUserTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BlockedUserTable>? orderBy,
    _is.OrderByListBuilder<BlockedUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BlockedUser>(
      columnValues: columnValues(BlockedUser.t.updateTable),
      where: where(BlockedUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BlockedUser.t),
      orderByList: orderByList?.call(BlockedUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BlockedUser]s in the list and returns the deleted rows.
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
  Future<List<BlockedUser>> delete(
    _is.DatabaseSession session,
    List<BlockedUser> rows, {
    _is.OrderByBuilder<BlockedUserTable>? orderBy,
    _is.OrderByListBuilder<BlockedUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BlockedUser>(
      rows,
      orderBy: orderBy?.call(BlockedUser.t),
      orderByList: orderByList?.call(BlockedUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BlockedUser].
  Future<BlockedUser> deleteRow(
    _is.DatabaseSession session,
    BlockedUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BlockedUser>(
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
  Future<List<BlockedUser>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BlockedUserTable> where,
    _is.OrderByBuilder<BlockedUserTable>? orderBy,
    _is.OrderByListBuilder<BlockedUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BlockedUser>(
      where: where(BlockedUser.t),
      orderBy: orderBy?.call(BlockedUser.t),
      orderByList: orderByList?.call(BlockedUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BlockedUserTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BlockedUser>(
      where: where?.call(BlockedUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BlockedUser] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BlockedUserTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BlockedUser>(
      where: where(BlockedUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
