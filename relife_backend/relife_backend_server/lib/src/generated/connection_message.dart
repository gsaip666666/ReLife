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

abstract class ConnectionMessage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ConnectionMessage._({
    this.id,
    required this.connectionId,
    required this.senderId,
    required this.senderName,
    required this.body,
    required this.isSystem,
    required this.sentAt,
  });

  factory ConnectionMessage({
    int? id,
    required int connectionId,
    required int senderId,
    required String senderName,
    required String body,
    required bool isSystem,
    required DateTime sentAt,
  }) = _ConnectionMessageImpl;

  factory ConnectionMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConnectionMessage(
      id: jsonSerialization['id'] as int?,
      connectionId: jsonSerialization['connectionId'] as int,
      senderId: jsonSerialization['senderId'] as int,
      senderName: jsonSerialization['senderName'] as String,
      body: jsonSerialization['body'] as String,
      isSystem: _is.BoolJsonExtension.fromJson(jsonSerialization['isSystem']),
      sentAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
    );
  }

  static final t = ConnectionMessageTable();

  static const db = ConnectionMessageRepository._();

  @override
  int? id;

  int connectionId;

  int senderId;

  String senderName;

  String body;

  bool isSystem;

  DateTime sentAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ConnectionMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConnectionMessage copyWith({
    int? id,
    int? connectionId,
    int? senderId,
    String? senderName,
    String? body,
    bool? isSystem,
    DateTime? sentAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConnectionMessage',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'senderId': senderId,
      'senderName': senderName,
      'body': body,
      'isSystem': isSystem,
      'sentAt': sentAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConnectionMessage',
      if (id != null) 'id': id,
      'connectionId': connectionId,
      'senderId': senderId,
      'senderName': senderName,
      'body': body,
      'isSystem': isSystem,
      'sentAt': sentAt.toJson(),
    };
  }

  static ConnectionMessageInclude include() {
    return ConnectionMessageInclude._();
  }

  static ConnectionMessageIncludeList includeList({
    _is.WhereExpressionBuilder<ConnectionMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConnectionMessageTable>? orderBy,
    _is.OrderByListBuilder<ConnectionMessageTable>? orderByList,
    ConnectionMessageInclude? include,
  }) {
    return ConnectionMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConnectionMessage.t),
      orderByList: orderByList?.call(ConnectionMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConnectionMessageImpl extends ConnectionMessage {
  _ConnectionMessageImpl({
    int? id,
    required int connectionId,
    required int senderId,
    required String senderName,
    required String body,
    required bool isSystem,
    required DateTime sentAt,
  }) : super._(
         id: id,
         connectionId: connectionId,
         senderId: senderId,
         senderName: senderName,
         body: body,
         isSystem: isSystem,
         sentAt: sentAt,
       );

  /// Returns a shallow copy of this [ConnectionMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ConnectionMessage copyWith({
    Object? id = _Undefined,
    int? connectionId,
    int? senderId,
    String? senderName,
    String? body,
    bool? isSystem,
    DateTime? sentAt,
  }) {
    return ConnectionMessage(
      id: id is int? ? id : this.id,
      connectionId: connectionId ?? this.connectionId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      body: body ?? this.body,
      isSystem: isSystem ?? this.isSystem,
      sentAt: sentAt ?? this.sentAt,
    );
  }
}

class ConnectionMessageUpdateTable
    extends _is.UpdateTable<ConnectionMessageTable> {
  ConnectionMessageUpdateTable(super.table);

  _is.ColumnValue<int, int> connectionId(int value) => _is.ColumnValue(
    table.connectionId,
    value,
  );

  _is.ColumnValue<int, int> senderId(int value) => _is.ColumnValue(
    table.senderId,
    value,
  );

  _is.ColumnValue<String, String> senderName(String value) => _is.ColumnValue(
    table.senderName,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<bool, bool> isSystem(bool value) => _is.ColumnValue(
    table.isSystem,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> sentAt(DateTime value) => _is.ColumnValue(
    table.sentAt,
    value,
  );
}

class ConnectionMessageTable extends _is.Table<int?> {
  ConnectionMessageTable({super.tableRelation})
    : super(tableName: 'connection_message') {
    updateTable = ConnectionMessageUpdateTable(this);
    connectionId = _is.ColumnInt(
      'connectionId',
      this,
    );
    senderId = _is.ColumnInt(
      'senderId',
      this,
    );
    senderName = _is.ColumnString(
      'senderName',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    isSystem = _is.ColumnBool(
      'isSystem',
      this,
    );
    sentAt = _is.ColumnDateTime(
      'sentAt',
      this,
    );
  }

  late final ConnectionMessageUpdateTable updateTable;

  late final _is.ColumnInt connectionId;

  late final _is.ColumnInt senderId;

  late final _is.ColumnString senderName;

  late final _is.ColumnString body;

  late final _is.ColumnBool isSystem;

  late final _is.ColumnDateTime sentAt;

  @override
  List<_is.Column> get columns => [
    id,
    connectionId,
    senderId,
    senderName,
    body,
    isSystem,
    sentAt,
  ];
}

class ConnectionMessageInclude extends _is.IncludeObject {
  ConnectionMessageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ConnectionMessage.t;
}

class ConnectionMessageIncludeList extends _is.IncludeList {
  ConnectionMessageIncludeList._({
    _is.WhereExpressionBuilder<ConnectionMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConnectionMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ConnectionMessage.t;
}

class ConnectionMessageRepository {
  const ConnectionMessageRepository._();

  /// Returns a list of [ConnectionMessage]s matching the given query parameters.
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
  Future<List<ConnectionMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConnectionMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConnectionMessageTable>? orderBy,
    _is.OrderByListBuilder<ConnectionMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConnectionMessage>(
      where: where?.call(ConnectionMessage.t),
      orderBy: orderBy?.call(ConnectionMessage.t),
      orderByList: orderByList?.call(ConnectionMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConnectionMessage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ConnectionMessage.t`.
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
  _ida.Stream<List<ConnectionMessage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConnectionMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConnectionMessageTable>? orderBy,
    _is.OrderByListBuilder<ConnectionMessageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConnectionMessage>(
      where: where?.call(ConnectionMessage.t),
      orderBy: orderBy?.call(ConnectionMessage.t),
      orderByList: orderByList?.call(ConnectionMessage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConnectionMessage] matching the given query parameters.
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
  Future<ConnectionMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConnectionMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<ConnectionMessageTable>? orderBy,
    _is.OrderByListBuilder<ConnectionMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConnectionMessage>(
      where: where?.call(ConnectionMessage.t),
      orderBy: orderBy?.call(ConnectionMessage.t),
      orderByList: orderByList?.call(ConnectionMessage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConnectionMessage] by its [id] or null if no such row exists.
  Future<ConnectionMessage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConnectionMessage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConnectionMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [ConnectionMessage]s will have their `id` fields set.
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
  Future<List<ConnectionMessage>> insert(
    _is.DatabaseSession session,
    List<ConnectionMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConnectionMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConnectionMessage] and returns the inserted row.
  ///
  /// The returned [ConnectionMessage] will have its `id` field set.
  Future<ConnectionMessage> insertRow(
    _is.DatabaseSession session,
    ConnectionMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConnectionMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConnectionMessage]s in the list and returns the resulting rows.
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
  /// The returned [ConnectionMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConnectionMessage>> upsert(
    _is.DatabaseSession session,
    List<ConnectionMessage> rows, {
    required _is.ColumnSelections<ConnectionMessageTable> conflictColumns,
    _is.ColumnSelections<ConnectionMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<ConnectionMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConnectionMessage>(
      rows,
      conflictColumns: conflictColumns(ConnectionMessage.t),
      updateColumns: updateColumns?.call(ConnectionMessage.t),
      updateWhere: updateWhere?.call(ConnectionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConnectionMessage] and returns the resulting row.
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
  /// The returned [ConnectionMessage] will have its `id` field set.
  Future<ConnectionMessage?> upsertRow(
    _is.DatabaseSession session,
    ConnectionMessage row, {
    required _is.ColumnSelections<ConnectionMessageTable> conflictColumns,
    _is.ColumnSelections<ConnectionMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<ConnectionMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConnectionMessage>(
      row,
      conflictColumns: conflictColumns(ConnectionMessage.t),
      updateColumns: updateColumns?.call(ConnectionMessage.t),
      updateWhere: updateWhere?.call(ConnectionMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConnectionMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConnectionMessage>> update(
    _is.DatabaseSession session,
    List<ConnectionMessage> rows, {
    _is.ColumnSelections<ConnectionMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConnectionMessage>(
      rows,
      columns: columns?.call(ConnectionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConnectionMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConnectionMessage> updateRow(
    _is.DatabaseSession session,
    ConnectionMessage row, {
    _is.ColumnSelections<ConnectionMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConnectionMessage>(
      row,
      columns: columns?.call(ConnectionMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConnectionMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConnectionMessage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ConnectionMessageUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConnectionMessage>(
      id,
      columnValues: columnValues(ConnectionMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConnectionMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConnectionMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConnectionMessageUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ConnectionMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConnectionMessageTable>? orderBy,
    _is.OrderByListBuilder<ConnectionMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConnectionMessage>(
      columnValues: columnValues(ConnectionMessage.t.updateTable),
      where: where(ConnectionMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConnectionMessage.t),
      orderByList: orderByList?.call(ConnectionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConnectionMessage]s in the list and returns the deleted rows.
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
  Future<List<ConnectionMessage>> delete(
    _is.DatabaseSession session,
    List<ConnectionMessage> rows, {
    _is.OrderByBuilder<ConnectionMessageTable>? orderBy,
    _is.OrderByListBuilder<ConnectionMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConnectionMessage>(
      rows,
      orderBy: orderBy?.call(ConnectionMessage.t),
      orderByList: orderByList?.call(ConnectionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConnectionMessage].
  Future<ConnectionMessage> deleteRow(
    _is.DatabaseSession session,
    ConnectionMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConnectionMessage>(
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
  Future<List<ConnectionMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConnectionMessageTable> where,
    _is.OrderByBuilder<ConnectionMessageTable>? orderBy,
    _is.OrderByListBuilder<ConnectionMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConnectionMessage>(
      where: where(ConnectionMessage.t),
      orderBy: orderBy?.call(ConnectionMessage.t),
      orderByList: orderByList?.call(ConnectionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConnectionMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConnectionMessage>(
      where: where?.call(ConnectionMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConnectionMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConnectionMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConnectionMessage>(
      where: where(ConnectionMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
