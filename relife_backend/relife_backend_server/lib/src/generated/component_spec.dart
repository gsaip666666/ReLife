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

abstract class ComponentSpec
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ComponentSpec._({
    this.id,
    required this.listingId,
    required this.specKey,
    required this.specLabel,
    required this.specValue,
    this.numericValue,
    this.unit,
  });

  factory ComponentSpec({
    int? id,
    required int listingId,
    required String specKey,
    required String specLabel,
    required String specValue,
    double? numericValue,
    String? unit,
  }) = _ComponentSpecImpl;

  factory ComponentSpec.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComponentSpec(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      specKey: jsonSerialization['specKey'] as String,
      specLabel: jsonSerialization['specLabel'] as String,
      specValue: jsonSerialization['specValue'] as String,
      numericValue: (jsonSerialization['numericValue'] as num?)?.toDouble(),
      unit: jsonSerialization['unit'] as String?,
    );
  }

  static final t = ComponentSpecTable();

  static const db = ComponentSpecRepository._();

  @override
  int? id;

  int listingId;

  String specKey;

  String specLabel;

  String specValue;

  double? numericValue;

  String? unit;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ComponentSpec]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ComponentSpec copyWith({
    int? id,
    int? listingId,
    String? specKey,
    String? specLabel,
    String? specValue,
    double? numericValue,
    String? unit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComponentSpec',
      if (id != null) 'id': id,
      'listingId': listingId,
      'specKey': specKey,
      'specLabel': specLabel,
      'specValue': specValue,
      if (numericValue != null) 'numericValue': numericValue,
      if (unit != null) 'unit': unit,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComponentSpec',
      if (id != null) 'id': id,
      'listingId': listingId,
      'specKey': specKey,
      'specLabel': specLabel,
      'specValue': specValue,
      if (numericValue != null) 'numericValue': numericValue,
      if (unit != null) 'unit': unit,
    };
  }

  static ComponentSpecInclude include() {
    return ComponentSpecInclude._();
  }

  static ComponentSpecIncludeList includeList({
    _is.WhereExpressionBuilder<ComponentSpecTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentSpecTable>? orderBy,
    _is.OrderByListBuilder<ComponentSpecTable>? orderByList,
    ComponentSpecInclude? include,
  }) {
    return ComponentSpecIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ComponentSpec.t),
      orderByList: orderByList?.call(ComponentSpec.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComponentSpecImpl extends ComponentSpec {
  _ComponentSpecImpl({
    int? id,
    required int listingId,
    required String specKey,
    required String specLabel,
    required String specValue,
    double? numericValue,
    String? unit,
  }) : super._(
         id: id,
         listingId: listingId,
         specKey: specKey,
         specLabel: specLabel,
         specValue: specValue,
         numericValue: numericValue,
         unit: unit,
       );

  /// Returns a shallow copy of this [ComponentSpec]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ComponentSpec copyWith({
    Object? id = _Undefined,
    int? listingId,
    String? specKey,
    String? specLabel,
    String? specValue,
    Object? numericValue = _Undefined,
    Object? unit = _Undefined,
  }) {
    return ComponentSpec(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      specKey: specKey ?? this.specKey,
      specLabel: specLabel ?? this.specLabel,
      specValue: specValue ?? this.specValue,
      numericValue: numericValue is double? ? numericValue : this.numericValue,
      unit: unit is String? ? unit : this.unit,
    );
  }
}

class ComponentSpecUpdateTable extends _is.UpdateTable<ComponentSpecTable> {
  ComponentSpecUpdateTable(super.table);

  _is.ColumnValue<int, int> listingId(int value) => _is.ColumnValue(
    table.listingId,
    value,
  );

  _is.ColumnValue<String, String> specKey(String value) => _is.ColumnValue(
    table.specKey,
    value,
  );

  _is.ColumnValue<String, String> specLabel(String value) => _is.ColumnValue(
    table.specLabel,
    value,
  );

  _is.ColumnValue<String, String> specValue(String value) => _is.ColumnValue(
    table.specValue,
    value,
  );

  _is.ColumnValue<double, double> numericValue(double? value) =>
      _is.ColumnValue(
        table.numericValue,
        value,
      );

  _is.ColumnValue<String, String> unit(String? value) => _is.ColumnValue(
    table.unit,
    value,
  );
}

class ComponentSpecTable extends _is.Table<int?> {
  ComponentSpecTable({super.tableRelation})
    : super(tableName: 'component_spec') {
    updateTable = ComponentSpecUpdateTable(this);
    listingId = _is.ColumnInt(
      'listingId',
      this,
    );
    specKey = _is.ColumnString(
      'specKey',
      this,
    );
    specLabel = _is.ColumnString(
      'specLabel',
      this,
    );
    specValue = _is.ColumnString(
      'specValue',
      this,
    );
    numericValue = _is.ColumnDouble(
      'numericValue',
      this,
    );
    unit = _is.ColumnString(
      'unit',
      this,
    );
  }

  late final ComponentSpecUpdateTable updateTable;

  late final _is.ColumnInt listingId;

  late final _is.ColumnString specKey;

  late final _is.ColumnString specLabel;

  late final _is.ColumnString specValue;

  late final _is.ColumnDouble numericValue;

  late final _is.ColumnString unit;

  @override
  List<_is.Column> get columns => [
    id,
    listingId,
    specKey,
    specLabel,
    specValue,
    numericValue,
    unit,
  ];
}

class ComponentSpecInclude extends _is.IncludeObject {
  ComponentSpecInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ComponentSpec.t;
}

class ComponentSpecIncludeList extends _is.IncludeList {
  ComponentSpecIncludeList._({
    _is.WhereExpressionBuilder<ComponentSpecTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ComponentSpec.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ComponentSpec.t;
}

class ComponentSpecRepository {
  const ComponentSpecRepository._();

  /// Returns a list of [ComponentSpec]s matching the given query parameters.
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
  Future<List<ComponentSpec>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentSpecTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentSpecTable>? orderBy,
    _is.OrderByListBuilder<ComponentSpecTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ComponentSpec>(
      where: where?.call(ComponentSpec.t),
      orderBy: orderBy?.call(ComponentSpec.t),
      orderByList: orderByList?.call(ComponentSpec.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ComponentSpec]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ComponentSpec.t`.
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
  _ida.Stream<List<ComponentSpec>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentSpecTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentSpecTable>? orderBy,
    _is.OrderByListBuilder<ComponentSpecTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ComponentSpec>(
      where: where?.call(ComponentSpec.t),
      orderBy: orderBy?.call(ComponentSpec.t),
      orderByList: orderByList?.call(ComponentSpec.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ComponentSpec] matching the given query parameters.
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
  Future<ComponentSpec?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentSpecTable>? where,
    int? offset,
    _is.OrderByBuilder<ComponentSpecTable>? orderBy,
    _is.OrderByListBuilder<ComponentSpecTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ComponentSpec>(
      where: where?.call(ComponentSpec.t),
      orderBy: orderBy?.call(ComponentSpec.t),
      orderByList: orderByList?.call(ComponentSpec.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ComponentSpec] by its [id] or null if no such row exists.
  Future<ComponentSpec?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ComponentSpec>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ComponentSpec]s in the list and returns the inserted rows.
  ///
  /// The returned [ComponentSpec]s will have their `id` fields set.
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
  Future<List<ComponentSpec>> insert(
    _is.DatabaseSession session,
    List<ComponentSpec> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ComponentSpec>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ComponentSpec] and returns the inserted row.
  ///
  /// The returned [ComponentSpec] will have its `id` field set.
  Future<ComponentSpec> insertRow(
    _is.DatabaseSession session,
    ComponentSpec row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ComponentSpec>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ComponentSpec]s in the list and returns the resulting rows.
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
  /// The returned [ComponentSpec]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ComponentSpec>> upsert(
    _is.DatabaseSession session,
    List<ComponentSpec> rows, {
    required _is.ColumnSelections<ComponentSpecTable> conflictColumns,
    _is.ColumnSelections<ComponentSpecTable>? updateColumns,
    _is.WhereExpressionBuilder<ComponentSpecTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ComponentSpec>(
      rows,
      conflictColumns: conflictColumns(ComponentSpec.t),
      updateColumns: updateColumns?.call(ComponentSpec.t),
      updateWhere: updateWhere?.call(ComponentSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ComponentSpec] and returns the resulting row.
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
  /// The returned [ComponentSpec] will have its `id` field set.
  Future<ComponentSpec?> upsertRow(
    _is.DatabaseSession session,
    ComponentSpec row, {
    required _is.ColumnSelections<ComponentSpecTable> conflictColumns,
    _is.ColumnSelections<ComponentSpecTable>? updateColumns,
    _is.WhereExpressionBuilder<ComponentSpecTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ComponentSpec>(
      row,
      conflictColumns: conflictColumns(ComponentSpec.t),
      updateColumns: updateColumns?.call(ComponentSpec.t),
      updateWhere: updateWhere?.call(ComponentSpec.t),
      transaction: transaction,
    );
  }

  /// Updates all [ComponentSpec]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ComponentSpec>> update(
    _is.DatabaseSession session,
    List<ComponentSpec> rows, {
    _is.ColumnSelections<ComponentSpecTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ComponentSpec>(
      rows,
      columns: columns?.call(ComponentSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ComponentSpec]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ComponentSpec> updateRow(
    _is.DatabaseSession session,
    ComponentSpec row, {
    _is.ColumnSelections<ComponentSpecTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ComponentSpec>(
      row,
      columns: columns?.call(ComponentSpec.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ComponentSpec] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ComponentSpec?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ComponentSpecUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ComponentSpec>(
      id,
      columnValues: columnValues(ComponentSpec.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ComponentSpec]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ComponentSpec>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ComponentSpecUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ComponentSpecTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentSpecTable>? orderBy,
    _is.OrderByListBuilder<ComponentSpecTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ComponentSpec>(
      columnValues: columnValues(ComponentSpec.t.updateTable),
      where: where(ComponentSpec.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ComponentSpec.t),
      orderByList: orderByList?.call(ComponentSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ComponentSpec]s in the list and returns the deleted rows.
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
  Future<List<ComponentSpec>> delete(
    _is.DatabaseSession session,
    List<ComponentSpec> rows, {
    _is.OrderByBuilder<ComponentSpecTable>? orderBy,
    _is.OrderByListBuilder<ComponentSpecTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ComponentSpec>(
      rows,
      orderBy: orderBy?.call(ComponentSpec.t),
      orderByList: orderByList?.call(ComponentSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ComponentSpec].
  Future<ComponentSpec> deleteRow(
    _is.DatabaseSession session,
    ComponentSpec row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ComponentSpec>(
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
  Future<List<ComponentSpec>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ComponentSpecTable> where,
    _is.OrderByBuilder<ComponentSpecTable>? orderBy,
    _is.OrderByListBuilder<ComponentSpecTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ComponentSpec>(
      where: where(ComponentSpec.t),
      orderBy: orderBy?.call(ComponentSpec.t),
      orderByList: orderByList?.call(ComponentSpec.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentSpecTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ComponentSpec>(
      where: where?.call(ComponentSpec.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ComponentSpec] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ComponentSpecTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ComponentSpec>(
      where: where(ComponentSpec.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
