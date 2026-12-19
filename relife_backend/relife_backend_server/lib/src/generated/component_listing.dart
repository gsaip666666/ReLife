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

abstract class ComponentListing
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ComponentListing._({
    this.id,
    required this.ownerId,
    required this.listingType,
    required this.status,
    required this.title,
    required this.description,
    required this.categoryKey,
    required this.condition,
    required this.quantity,
    required this.unit,
    required this.pricingType,
    required this.priceInr,
    required this.locality,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.pickupNotes,
    required this.tagsCsv,
    this.primaryPhotoPath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ComponentListing({
    int? id,
    required int ownerId,
    required String listingType,
    required String status,
    required String title,
    required String description,
    required String categoryKey,
    required String condition,
    required int quantity,
    required String unit,
    required String pricingType,
    required int priceInr,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String pickupNotes,
    required String tagsCsv,
    String? primaryPhotoPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ComponentListingImpl;

  factory ComponentListing.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComponentListing(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      listingType: jsonSerialization['listingType'] as String,
      status: jsonSerialization['status'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      categoryKey: jsonSerialization['categoryKey'] as String,
      condition: jsonSerialization['condition'] as String,
      quantity: jsonSerialization['quantity'] as int,
      unit: jsonSerialization['unit'] as String,
      pricingType: jsonSerialization['pricingType'] as String,
      priceInr: jsonSerialization['priceInr'] as int,
      locality: jsonSerialization['locality'] as String,
      city: jsonSerialization['city'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      pickupNotes: jsonSerialization['pickupNotes'] as String,
      tagsCsv: jsonSerialization['tagsCsv'] as String,
      primaryPhotoPath: jsonSerialization['primaryPhotoPath'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ComponentListingTable();

  static const db = ComponentListingRepository._();

  @override
  int? id;

  int ownerId;

  String listingType;

  String status;

  String title;

  String description;

  String categoryKey;

  String condition;

  int quantity;

  String unit;

  String pricingType;

  int priceInr;

  String locality;

  String city;

  double latitude;

  double longitude;

  String pickupNotes;

  String tagsCsv;

  String? primaryPhotoPath;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ComponentListing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ComponentListing copyWith({
    int? id,
    int? ownerId,
    String? listingType,
    String? status,
    String? title,
    String? description,
    String? categoryKey,
    String? condition,
    int? quantity,
    String? unit,
    String? pricingType,
    int? priceInr,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? pickupNotes,
    String? tagsCsv,
    String? primaryPhotoPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComponentListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'listingType': listingType,
      'status': status,
      'title': title,
      'description': description,
      'categoryKey': categoryKey,
      'condition': condition,
      'quantity': quantity,
      'unit': unit,
      'pricingType': pricingType,
      'priceInr': priceInr,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'pickupNotes': pickupNotes,
      'tagsCsv': tagsCsv,
      if (primaryPhotoPath != null) 'primaryPhotoPath': primaryPhotoPath,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComponentListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'listingType': listingType,
      'status': status,
      'title': title,
      'description': description,
      'categoryKey': categoryKey,
      'condition': condition,
      'quantity': quantity,
      'unit': unit,
      'pricingType': pricingType,
      'priceInr': priceInr,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'pickupNotes': pickupNotes,
      'tagsCsv': tagsCsv,
      if (primaryPhotoPath != null) 'primaryPhotoPath': primaryPhotoPath,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ComponentListingInclude include() {
    return ComponentListingInclude._();
  }

  static ComponentListingIncludeList includeList({
    _is.WhereExpressionBuilder<ComponentListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentListingTable>? orderBy,
    _is.OrderByListBuilder<ComponentListingTable>? orderByList,
    ComponentListingInclude? include,
  }) {
    return ComponentListingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ComponentListing.t),
      orderByList: orderByList?.call(ComponentListing.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComponentListingImpl extends ComponentListing {
  _ComponentListingImpl({
    int? id,
    required int ownerId,
    required String listingType,
    required String status,
    required String title,
    required String description,
    required String categoryKey,
    required String condition,
    required int quantity,
    required String unit,
    required String pricingType,
    required int priceInr,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String pickupNotes,
    required String tagsCsv,
    String? primaryPhotoPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         listingType: listingType,
         status: status,
         title: title,
         description: description,
         categoryKey: categoryKey,
         condition: condition,
         quantity: quantity,
         unit: unit,
         pricingType: pricingType,
         priceInr: priceInr,
         locality: locality,
         city: city,
         latitude: latitude,
         longitude: longitude,
         pickupNotes: pickupNotes,
         tagsCsv: tagsCsv,
         primaryPhotoPath: primaryPhotoPath,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ComponentListing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ComponentListing copyWith({
    Object? id = _Undefined,
    int? ownerId,
    String? listingType,
    String? status,
    String? title,
    String? description,
    String? categoryKey,
    String? condition,
    int? quantity,
    String? unit,
    String? pricingType,
    int? priceInr,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? pickupNotes,
    String? tagsCsv,
    Object? primaryPhotoPath = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ComponentListing(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      listingType: listingType ?? this.listingType,
      status: status ?? this.status,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryKey: categoryKey ?? this.categoryKey,
      condition: condition ?? this.condition,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      pricingType: pricingType ?? this.pricingType,
      priceInr: priceInr ?? this.priceInr,
      locality: locality ?? this.locality,
      city: city ?? this.city,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      pickupNotes: pickupNotes ?? this.pickupNotes,
      tagsCsv: tagsCsv ?? this.tagsCsv,
      primaryPhotoPath: primaryPhotoPath is String?
          ? primaryPhotoPath
          : this.primaryPhotoPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ComponentListingUpdateTable
    extends _is.UpdateTable<ComponentListingTable> {
  ComponentListingUpdateTable(super.table);

  _is.ColumnValue<int, int> ownerId(int value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<String, String> listingType(String value) => _is.ColumnValue(
    table.listingType,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> categoryKey(String value) => _is.ColumnValue(
    table.categoryKey,
    value,
  );

  _is.ColumnValue<String, String> condition(String value) => _is.ColumnValue(
    table.condition,
    value,
  );

  _is.ColumnValue<int, int> quantity(int value) => _is.ColumnValue(
    table.quantity,
    value,
  );

  _is.ColumnValue<String, String> unit(String value) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<String, String> pricingType(String value) => _is.ColumnValue(
    table.pricingType,
    value,
  );

  _is.ColumnValue<int, int> priceInr(int value) => _is.ColumnValue(
    table.priceInr,
    value,
  );

  _is.ColumnValue<String, String> locality(String value) => _is.ColumnValue(
    table.locality,
    value,
  );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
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

  _is.ColumnValue<String, String> pickupNotes(String value) => _is.ColumnValue(
    table.pickupNotes,
    value,
  );

  _is.ColumnValue<String, String> tagsCsv(String value) => _is.ColumnValue(
    table.tagsCsv,
    value,
  );

  _is.ColumnValue<String, String> primaryPhotoPath(String? value) =>
      _is.ColumnValue(
        table.primaryPhotoPath,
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

class ComponentListingTable extends _is.Table<int?> {
  ComponentListingTable({super.tableRelation})
    : super(tableName: 'component_listing') {
    updateTable = ComponentListingUpdateTable(this);
    ownerId = _is.ColumnInt(
      'ownerId',
      this,
    );
    listingType = _is.ColumnString(
      'listingType',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    categoryKey = _is.ColumnString(
      'categoryKey',
      this,
    );
    condition = _is.ColumnString(
      'condition',
      this,
    );
    quantity = _is.ColumnInt(
      'quantity',
      this,
    );
    unit = _is.ColumnString(
      'unit',
      this,
    );
    pricingType = _is.ColumnString(
      'pricingType',
      this,
    );
    priceInr = _is.ColumnInt(
      'priceInr',
      this,
    );
    locality = _is.ColumnString(
      'locality',
      this,
    );
    city = _is.ColumnString(
      'city',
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
    pickupNotes = _is.ColumnString(
      'pickupNotes',
      this,
    );
    tagsCsv = _is.ColumnString(
      'tagsCsv',
      this,
    );
    primaryPhotoPath = _is.ColumnString(
      'primaryPhotoPath',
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

  late final ComponentListingUpdateTable updateTable;

  late final _is.ColumnInt ownerId;

  late final _is.ColumnString listingType;

  late final _is.ColumnString status;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString categoryKey;

  late final _is.ColumnString condition;

  late final _is.ColumnInt quantity;

  late final _is.ColumnString unit;

  late final _is.ColumnString pricingType;

  late final _is.ColumnInt priceInr;

  late final _is.ColumnString locality;

  late final _is.ColumnString city;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnString pickupNotes;

  late final _is.ColumnString tagsCsv;

  late final _is.ColumnString primaryPhotoPath;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    listingType,
    status,
    title,
    description,
    categoryKey,
    condition,
    quantity,
    unit,
    pricingType,
    priceInr,
    locality,
    city,
    latitude,
    longitude,
    pickupNotes,
    tagsCsv,
    primaryPhotoPath,
    createdAt,
    updatedAt,
  ];
}

class ComponentListingInclude extends _is.IncludeObject {
  ComponentListingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ComponentListing.t;
}

class ComponentListingIncludeList extends _is.IncludeList {
  ComponentListingIncludeList._({
    _is.WhereExpressionBuilder<ComponentListingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ComponentListing.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ComponentListing.t;
}

class ComponentListingRepository {
  const ComponentListingRepository._();

  /// Returns a list of [ComponentListing]s matching the given query parameters.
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
  Future<List<ComponentListing>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentListingTable>? orderBy,
    _is.OrderByListBuilder<ComponentListingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ComponentListing>(
      where: where?.call(ComponentListing.t),
      orderBy: orderBy?.call(ComponentListing.t),
      orderByList: orderByList?.call(ComponentListing.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ComponentListing]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ComponentListing.t`.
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
  _ida.Stream<List<ComponentListing>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentListingTable>? orderBy,
    _is.OrderByListBuilder<ComponentListingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ComponentListing>(
      where: where?.call(ComponentListing.t),
      orderBy: orderBy?.call(ComponentListing.t),
      orderByList: orderByList?.call(ComponentListing.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ComponentListing] matching the given query parameters.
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
  Future<ComponentListing?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentListingTable>? where,
    int? offset,
    _is.OrderByBuilder<ComponentListingTable>? orderBy,
    _is.OrderByListBuilder<ComponentListingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ComponentListing>(
      where: where?.call(ComponentListing.t),
      orderBy: orderBy?.call(ComponentListing.t),
      orderByList: orderByList?.call(ComponentListing.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ComponentListing] by its [id] or null if no such row exists.
  Future<ComponentListing?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ComponentListing>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ComponentListing]s in the list and returns the inserted rows.
  ///
  /// The returned [ComponentListing]s will have their `id` fields set.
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
  Future<List<ComponentListing>> insert(
    _is.DatabaseSession session,
    List<ComponentListing> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ComponentListing>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ComponentListing] and returns the inserted row.
  ///
  /// The returned [ComponentListing] will have its `id` field set.
  Future<ComponentListing> insertRow(
    _is.DatabaseSession session,
    ComponentListing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ComponentListing>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ComponentListing]s in the list and returns the resulting rows.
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
  /// The returned [ComponentListing]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ComponentListing>> upsert(
    _is.DatabaseSession session,
    List<ComponentListing> rows, {
    required _is.ColumnSelections<ComponentListingTable> conflictColumns,
    _is.ColumnSelections<ComponentListingTable>? updateColumns,
    _is.WhereExpressionBuilder<ComponentListingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ComponentListing>(
      rows,
      conflictColumns: conflictColumns(ComponentListing.t),
      updateColumns: updateColumns?.call(ComponentListing.t),
      updateWhere: updateWhere?.call(ComponentListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ComponentListing] and returns the resulting row.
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
  /// The returned [ComponentListing] will have its `id` field set.
  Future<ComponentListing?> upsertRow(
    _is.DatabaseSession session,
    ComponentListing row, {
    required _is.ColumnSelections<ComponentListingTable> conflictColumns,
    _is.ColumnSelections<ComponentListingTable>? updateColumns,
    _is.WhereExpressionBuilder<ComponentListingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ComponentListing>(
      row,
      conflictColumns: conflictColumns(ComponentListing.t),
      updateColumns: updateColumns?.call(ComponentListing.t),
      updateWhere: updateWhere?.call(ComponentListing.t),
      transaction: transaction,
    );
  }

  /// Updates all [ComponentListing]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ComponentListing>> update(
    _is.DatabaseSession session,
    List<ComponentListing> rows, {
    _is.ColumnSelections<ComponentListingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ComponentListing>(
      rows,
      columns: columns?.call(ComponentListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ComponentListing]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ComponentListing> updateRow(
    _is.DatabaseSession session,
    ComponentListing row, {
    _is.ColumnSelections<ComponentListingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ComponentListing>(
      row,
      columns: columns?.call(ComponentListing.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ComponentListing] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ComponentListing?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ComponentListingUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ComponentListing>(
      id,
      columnValues: columnValues(ComponentListing.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ComponentListing]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ComponentListing>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ComponentListingUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ComponentListingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComponentListingTable>? orderBy,
    _is.OrderByListBuilder<ComponentListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ComponentListing>(
      columnValues: columnValues(ComponentListing.t.updateTable),
      where: where(ComponentListing.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ComponentListing.t),
      orderByList: orderByList?.call(ComponentListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ComponentListing]s in the list and returns the deleted rows.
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
  Future<List<ComponentListing>> delete(
    _is.DatabaseSession session,
    List<ComponentListing> rows, {
    _is.OrderByBuilder<ComponentListingTable>? orderBy,
    _is.OrderByListBuilder<ComponentListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ComponentListing>(
      rows,
      orderBy: orderBy?.call(ComponentListing.t),
      orderByList: orderByList?.call(ComponentListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ComponentListing].
  Future<ComponentListing> deleteRow(
    _is.DatabaseSession session,
    ComponentListing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ComponentListing>(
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
  Future<List<ComponentListing>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ComponentListingTable> where,
    _is.OrderByBuilder<ComponentListingTable>? orderBy,
    _is.OrderByListBuilder<ComponentListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ComponentListing>(
      where: where(ComponentListing.t),
      orderBy: orderBy?.call(ComponentListing.t),
      orderByList: orderByList?.call(ComponentListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComponentListingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ComponentListing>(
      where: where?.call(ComponentListing.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ComponentListing] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ComponentListingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ComponentListing>(
      where: where(ComponentListing.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
