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

abstract class ElectronicsCategory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ElectronicsCategory._({
    this.id,
    required this.key,
    required this.label,
    required this.shortLabel,
    required this.description,
    required this.displayOrder,
  });

  factory ElectronicsCategory({
    int? id,
    required String key,
    required String label,
    required String shortLabel,
    required String description,
    required int displayOrder,
  }) = _ElectronicsCategoryImpl;

  factory ElectronicsCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ElectronicsCategory(
      id: jsonSerialization['id'] as int?,
      key: jsonSerialization['key'] as String,
      label: jsonSerialization['label'] as String,
      shortLabel: jsonSerialization['shortLabel'] as String,
      description: jsonSerialization['description'] as String,
      displayOrder: jsonSerialization['displayOrder'] as int,
    );
  }

  static final t = ElectronicsCategoryTable();

  static const db = ElectronicsCategoryRepository._();

  @override
  int? id;

  String key;

  String label;

  String shortLabel;

  String description;

  int displayOrder;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ElectronicsCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ElectronicsCategory copyWith({
    int? id,
    String? key,
    String? label,
    String? shortLabel,
    String? description,
    int? displayOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ElectronicsCategory',
      if (id != null) 'id': id,
      'key': key,
      'label': label,
      'shortLabel': shortLabel,
      'description': description,
      'displayOrder': displayOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ElectronicsCategory',
      if (id != null) 'id': id,
      'key': key,
      'label': label,
      'shortLabel': shortLabel,
      'description': description,
      'displayOrder': displayOrder,
    };
  }

  static ElectronicsCategoryInclude include() {
    return ElectronicsCategoryInclude._();
  }

  static ElectronicsCategoryIncludeList includeList({
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ElectronicsCategoryTable>? orderBy,
    _is.OrderByListBuilder<ElectronicsCategoryTable>? orderByList,
    ElectronicsCategoryInclude? include,
  }) {
    return ElectronicsCategoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ElectronicsCategory.t),
      orderByList: orderByList?.call(ElectronicsCategory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ElectronicsCategoryImpl extends ElectronicsCategory {
  _ElectronicsCategoryImpl({
    int? id,
    required String key,
    required String label,
    required String shortLabel,
    required String description,
    required int displayOrder,
  }) : super._(
         id: id,
         key: key,
         label: label,
         shortLabel: shortLabel,
         description: description,
         displayOrder: displayOrder,
       );

  /// Returns a shallow copy of this [ElectronicsCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ElectronicsCategory copyWith({
    Object? id = _Undefined,
    String? key,
    String? label,
    String? shortLabel,
    String? description,
    int? displayOrder,
  }) {
    return ElectronicsCategory(
      id: id is int? ? id : this.id,
      key: key ?? this.key,
      label: label ?? this.label,
      shortLabel: shortLabel ?? this.shortLabel,
      description: description ?? this.description,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }
}

class ElectronicsCategoryUpdateTable
    extends _is.UpdateTable<ElectronicsCategoryTable> {
  ElectronicsCategoryUpdateTable(super.table);

  _is.ColumnValue<String, String> key(String value) => _is.ColumnValue(
    table.key,
    value,
  );

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<String, String> shortLabel(String value) => _is.ColumnValue(
    table.shortLabel,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> displayOrder(int value) => _is.ColumnValue(
    table.displayOrder,
    value,
  );
}

class ElectronicsCategoryTable extends _is.Table<int?> {
  ElectronicsCategoryTable({super.tableRelation})
    : super(tableName: 'electronics_category') {
    updateTable = ElectronicsCategoryUpdateTable(this);
    key = _is.ColumnString(
      'key',
      this,
    );
    label = _is.ColumnString(
      'label',
      this,
    );
    shortLabel = _is.ColumnString(
      'shortLabel',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    displayOrder = _is.ColumnInt(
      'displayOrder',
      this,
    );
  }

  late final ElectronicsCategoryUpdateTable updateTable;

  late final _is.ColumnString key;

  late final _is.ColumnString label;

  late final _is.ColumnString shortLabel;

  late final _is.ColumnString description;

  late final _is.ColumnInt displayOrder;

  @override
  List<_is.Column> get columns => [
    id,
    key,
    label,
    shortLabel,
    description,
    displayOrder,
  ];
}

class ElectronicsCategoryInclude extends _is.IncludeObject {
  ElectronicsCategoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ElectronicsCategory.t;
}

class ElectronicsCategoryIncludeList extends _is.IncludeList {
  ElectronicsCategoryIncludeList._({
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ElectronicsCategory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ElectronicsCategory.t;
}

class ElectronicsCategoryRepository {
  const ElectronicsCategoryRepository._();

  /// Returns a list of [ElectronicsCategory]s matching the given query parameters.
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
  Future<List<ElectronicsCategory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ElectronicsCategoryTable>? orderBy,
    _is.OrderByListBuilder<ElectronicsCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ElectronicsCategory>(
      where: where?.call(ElectronicsCategory.t),
      orderBy: orderBy?.call(ElectronicsCategory.t),
      orderByList: orderByList?.call(ElectronicsCategory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ElectronicsCategory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ElectronicsCategory.t`.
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
  _ida.Stream<List<ElectronicsCategory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ElectronicsCategoryTable>? orderBy,
    _is.OrderByListBuilder<ElectronicsCategoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ElectronicsCategory>(
      where: where?.call(ElectronicsCategory.t),
      orderBy: orderBy?.call(ElectronicsCategory.t),
      orderByList: orderByList?.call(ElectronicsCategory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ElectronicsCategory] matching the given query parameters.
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
  Future<ElectronicsCategory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? where,
    int? offset,
    _is.OrderByBuilder<ElectronicsCategoryTable>? orderBy,
    _is.OrderByListBuilder<ElectronicsCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ElectronicsCategory>(
      where: where?.call(ElectronicsCategory.t),
      orderBy: orderBy?.call(ElectronicsCategory.t),
      orderByList: orderByList?.call(ElectronicsCategory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ElectronicsCategory] by its [id] or null if no such row exists.
  Future<ElectronicsCategory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ElectronicsCategory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ElectronicsCategory]s in the list and returns the inserted rows.
  ///
  /// The returned [ElectronicsCategory]s will have their `id` fields set.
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
  Future<List<ElectronicsCategory>> insert(
    _is.DatabaseSession session,
    List<ElectronicsCategory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ElectronicsCategory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ElectronicsCategory] and returns the inserted row.
  ///
  /// The returned [ElectronicsCategory] will have its `id` field set.
  Future<ElectronicsCategory> insertRow(
    _is.DatabaseSession session,
    ElectronicsCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ElectronicsCategory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ElectronicsCategory]s in the list and returns the resulting rows.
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
  /// The returned [ElectronicsCategory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ElectronicsCategory>> upsert(
    _is.DatabaseSession session,
    List<ElectronicsCategory> rows, {
    required _is.ColumnSelections<ElectronicsCategoryTable> conflictColumns,
    _is.ColumnSelections<ElectronicsCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ElectronicsCategory>(
      rows,
      conflictColumns: conflictColumns(ElectronicsCategory.t),
      updateColumns: updateColumns?.call(ElectronicsCategory.t),
      updateWhere: updateWhere?.call(ElectronicsCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ElectronicsCategory] and returns the resulting row.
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
  /// The returned [ElectronicsCategory] will have its `id` field set.
  Future<ElectronicsCategory?> upsertRow(
    _is.DatabaseSession session,
    ElectronicsCategory row, {
    required _is.ColumnSelections<ElectronicsCategoryTable> conflictColumns,
    _is.ColumnSelections<ElectronicsCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ElectronicsCategory>(
      row,
      conflictColumns: conflictColumns(ElectronicsCategory.t),
      updateColumns: updateColumns?.call(ElectronicsCategory.t),
      updateWhere: updateWhere?.call(ElectronicsCategory.t),
      transaction: transaction,
    );
  }

  /// Updates all [ElectronicsCategory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ElectronicsCategory>> update(
    _is.DatabaseSession session,
    List<ElectronicsCategory> rows, {
    _is.ColumnSelections<ElectronicsCategoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ElectronicsCategory>(
      rows,
      columns: columns?.call(ElectronicsCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ElectronicsCategory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ElectronicsCategory> updateRow(
    _is.DatabaseSession session,
    ElectronicsCategory row, {
    _is.ColumnSelections<ElectronicsCategoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ElectronicsCategory>(
      row,
      columns: columns?.call(ElectronicsCategory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ElectronicsCategory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ElectronicsCategory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ElectronicsCategoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ElectronicsCategory>(
      id,
      columnValues: columnValues(ElectronicsCategory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ElectronicsCategory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ElectronicsCategory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ElectronicsCategoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ElectronicsCategoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ElectronicsCategoryTable>? orderBy,
    _is.OrderByListBuilder<ElectronicsCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ElectronicsCategory>(
      columnValues: columnValues(ElectronicsCategory.t.updateTable),
      where: where(ElectronicsCategory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ElectronicsCategory.t),
      orderByList: orderByList?.call(ElectronicsCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ElectronicsCategory]s in the list and returns the deleted rows.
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
  Future<List<ElectronicsCategory>> delete(
    _is.DatabaseSession session,
    List<ElectronicsCategory> rows, {
    _is.OrderByBuilder<ElectronicsCategoryTable>? orderBy,
    _is.OrderByListBuilder<ElectronicsCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ElectronicsCategory>(
      rows,
      orderBy: orderBy?.call(ElectronicsCategory.t),
      orderByList: orderByList?.call(ElectronicsCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ElectronicsCategory].
  Future<ElectronicsCategory> deleteRow(
    _is.DatabaseSession session,
    ElectronicsCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ElectronicsCategory>(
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
  Future<List<ElectronicsCategory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ElectronicsCategoryTable> where,
    _is.OrderByBuilder<ElectronicsCategoryTable>? orderBy,
    _is.OrderByListBuilder<ElectronicsCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ElectronicsCategory>(
      where: where(ElectronicsCategory.t),
      orderBy: orderBy?.call(ElectronicsCategory.t),
      orderByList: orderByList?.call(ElectronicsCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ElectronicsCategoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ElectronicsCategory>(
      where: where?.call(ElectronicsCategory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ElectronicsCategory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ElectronicsCategoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ElectronicsCategory>(
      where: where(ElectronicsCategory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
