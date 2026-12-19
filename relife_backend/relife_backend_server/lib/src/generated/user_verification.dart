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

abstract class UserVerification
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserVerification._({
    this.id,
    required this.userId,
    required this.channel,
    required this.target,
    required this.codeHash,
    required this.expiresAt,
    this.verifiedAt,
    required this.attempts,
    required this.createdAt,
  });

  factory UserVerification({
    int? id,
    required int userId,
    required String channel,
    required String target,
    required String codeHash,
    required DateTime expiresAt,
    DateTime? verifiedAt,
    required int attempts,
    required DateTime createdAt,
  }) = _UserVerificationImpl;

  factory UserVerification.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserVerification(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      channel: jsonSerialization['channel'] as String,
      target: jsonSerialization['target'] as String,
      codeHash: jsonSerialization['codeHash'] as String,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
      attempts: jsonSerialization['attempts'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = UserVerificationTable();

  static const db = UserVerificationRepository._();

  @override
  int? id;

  int userId;

  String channel;

  String target;

  String codeHash;

  DateTime expiresAt;

  DateTime? verifiedAt;

  int attempts;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserVerification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserVerification copyWith({
    int? id,
    int? userId,
    String? channel,
    String? target,
    String? codeHash,
    DateTime? expiresAt,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    int? attempts,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserVerification',
      if (id != null) 'id': id,
      'userId': userId,
      'channel': channel,
      'target': target,
      'codeHash': codeHash,
      'expiresAt': expiresAt.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'attempts': attempts,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static UserVerificationInclude include() {
    return UserVerificationInclude._();
  }

  static UserVerificationIncludeList includeList({
    _is.WhereExpressionBuilder<UserVerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserVerificationTable>? orderBy,
    _is.OrderByListBuilder<UserVerificationTable>? orderByList,
    UserVerificationInclude? include,
  }) {
    return UserVerificationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserVerification.t),
      orderByList: orderByList?.call(UserVerification.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserVerificationImpl extends UserVerification {
  _UserVerificationImpl({
    int? id,
    required int userId,
    required String channel,
    required String target,
    required String codeHash,
    required DateTime expiresAt,
    DateTime? verifiedAt,
    required int attempts,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         channel: channel,
         target: target,
         codeHash: codeHash,
         expiresAt: expiresAt,
         verifiedAt: verifiedAt,
         attempts: attempts,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserVerification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserVerification copyWith({
    Object? id = _Undefined,
    int? userId,
    String? channel,
    String? target,
    String? codeHash,
    DateTime? expiresAt,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    int? attempts,
    DateTime? createdAt,
  }) {
    return UserVerification(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      channel: channel ?? this.channel,
      target: target ?? this.target,
      codeHash: codeHash ?? this.codeHash,
      expiresAt: expiresAt ?? this.expiresAt,
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      attempts: attempts ?? this.attempts,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class UserVerificationUpdateTable
    extends _is.UpdateTable<UserVerificationTable> {
  UserVerificationUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> channel(String value) => _is.ColumnValue(
    table.channel,
    value,
  );

  _is.ColumnValue<String, String> target(String value) => _is.ColumnValue(
    table.target,
    value,
  );

  _is.ColumnValue<String, String> codeHash(String value) => _is.ColumnValue(
    table.codeHash,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<int, int> attempts(int value) => _is.ColumnValue(
    table.attempts,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class UserVerificationTable extends _is.Table<int?> {
  UserVerificationTable({super.tableRelation})
    : super(tableName: 'user_verification') {
    updateTable = UserVerificationUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    channel = _is.ColumnString(
      'channel',
      this,
    );
    target = _is.ColumnString(
      'target',
      this,
    );
    codeHash = _is.ColumnString(
      'codeHash',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    attempts = _is.ColumnInt(
      'attempts',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final UserVerificationUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString channel;

  late final _is.ColumnString target;

  late final _is.ColumnString codeHash;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime verifiedAt;

  late final _is.ColumnInt attempts;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    channel,
    target,
    codeHash,
    expiresAt,
    verifiedAt,
    attempts,
    createdAt,
  ];
}

class UserVerificationInclude extends _is.IncludeObject {
  UserVerificationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserVerification.t;
}

class UserVerificationIncludeList extends _is.IncludeList {
  UserVerificationIncludeList._({
    _is.WhereExpressionBuilder<UserVerificationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserVerification.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserVerification.t;
}

class UserVerificationRepository {
  const UserVerificationRepository._();

  /// Returns a list of [UserVerification]s matching the given query parameters.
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
  Future<List<UserVerification>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserVerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserVerificationTable>? orderBy,
    _is.OrderByListBuilder<UserVerificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserVerification>(
      where: where?.call(UserVerification.t),
      orderBy: orderBy?.call(UserVerification.t),
      orderByList: orderByList?.call(UserVerification.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserVerification]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserVerification.t`.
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
  _ida.Stream<List<UserVerification>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserVerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserVerificationTable>? orderBy,
    _is.OrderByListBuilder<UserVerificationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserVerification>(
      where: where?.call(UserVerification.t),
      orderBy: orderBy?.call(UserVerification.t),
      orderByList: orderByList?.call(UserVerification.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserVerification] matching the given query parameters.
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
  Future<UserVerification?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserVerificationTable>? where,
    int? offset,
    _is.OrderByBuilder<UserVerificationTable>? orderBy,
    _is.OrderByListBuilder<UserVerificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserVerification>(
      where: where?.call(UserVerification.t),
      orderBy: orderBy?.call(UserVerification.t),
      orderByList: orderByList?.call(UserVerification.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserVerification] by its [id] or null if no such row exists.
  Future<UserVerification?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserVerification>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserVerification]s in the list and returns the inserted rows.
  ///
  /// The returned [UserVerification]s will have their `id` fields set.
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
  Future<List<UserVerification>> insert(
    _is.DatabaseSession session,
    List<UserVerification> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserVerification>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserVerification] and returns the inserted row.
  ///
  /// The returned [UserVerification] will have its `id` field set.
  Future<UserVerification> insertRow(
    _is.DatabaseSession session,
    UserVerification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserVerification>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserVerification]s in the list and returns the resulting rows.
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
  /// The returned [UserVerification]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserVerification>> upsert(
    _is.DatabaseSession session,
    List<UserVerification> rows, {
    required _is.ColumnSelections<UserVerificationTable> conflictColumns,
    _is.ColumnSelections<UserVerificationTable>? updateColumns,
    _is.WhereExpressionBuilder<UserVerificationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserVerification>(
      rows,
      conflictColumns: conflictColumns(UserVerification.t),
      updateColumns: updateColumns?.call(UserVerification.t),
      updateWhere: updateWhere?.call(UserVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserVerification] and returns the resulting row.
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
  /// The returned [UserVerification] will have its `id` field set.
  Future<UserVerification?> upsertRow(
    _is.DatabaseSession session,
    UserVerification row, {
    required _is.ColumnSelections<UserVerificationTable> conflictColumns,
    _is.ColumnSelections<UserVerificationTable>? updateColumns,
    _is.WhereExpressionBuilder<UserVerificationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserVerification>(
      row,
      conflictColumns: conflictColumns(UserVerification.t),
      updateColumns: updateColumns?.call(UserVerification.t),
      updateWhere: updateWhere?.call(UserVerification.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserVerification]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserVerification>> update(
    _is.DatabaseSession session,
    List<UserVerification> rows, {
    _is.ColumnSelections<UserVerificationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserVerification>(
      rows,
      columns: columns?.call(UserVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserVerification]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserVerification> updateRow(
    _is.DatabaseSession session,
    UserVerification row, {
    _is.ColumnSelections<UserVerificationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserVerification>(
      row,
      columns: columns?.call(UserVerification.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserVerification] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserVerification?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserVerificationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserVerification>(
      id,
      columnValues: columnValues(UserVerification.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserVerification]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserVerification>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserVerificationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<UserVerificationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserVerificationTable>? orderBy,
    _is.OrderByListBuilder<UserVerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserVerification>(
      columnValues: columnValues(UserVerification.t.updateTable),
      where: where(UserVerification.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserVerification.t),
      orderByList: orderByList?.call(UserVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserVerification]s in the list and returns the deleted rows.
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
  Future<List<UserVerification>> delete(
    _is.DatabaseSession session,
    List<UserVerification> rows, {
    _is.OrderByBuilder<UserVerificationTable>? orderBy,
    _is.OrderByListBuilder<UserVerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserVerification>(
      rows,
      orderBy: orderBy?.call(UserVerification.t),
      orderByList: orderByList?.call(UserVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserVerification].
  Future<UserVerification> deleteRow(
    _is.DatabaseSession session,
    UserVerification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserVerification>(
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
  Future<List<UserVerification>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserVerificationTable> where,
    _is.OrderByBuilder<UserVerificationTable>? orderBy,
    _is.OrderByListBuilder<UserVerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserVerification>(
      where: where(UserVerification.t),
      orderBy: orderBy?.call(UserVerification.t),
      orderByList: orderByList?.call(UserVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserVerificationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserVerification>(
      where: where?.call(UserVerification.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserVerification] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserVerificationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserVerification>(
      where: where(UserVerification.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
