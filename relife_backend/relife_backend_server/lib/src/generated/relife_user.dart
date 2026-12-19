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

abstract class RelifeUser
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RelifeUser._({
    this.id,
    required this.email,
    this.phone,
    required this.passwordHash,
    required this.passwordSalt,
    required this.name,
    required this.bio,
    required this.organization,
    required this.role,
    required this.accountIntent,
    required this.locality,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.interestsCsv,
    required this.isContactVerified,
    required this.isIdentityVerified,
    required this.averageRating,
    required this.reviewCount,
    required this.completedExchanges,
    required this.isSuspended,
    required this.createdAt,
  });

  factory RelifeUser({
    int? id,
    required String email,
    String? phone,
    required String passwordHash,
    required String passwordSalt,
    required String name,
    required String bio,
    required String organization,
    required String role,
    required String accountIntent,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String interestsCsv,
    required bool isContactVerified,
    required bool isIdentityVerified,
    required double averageRating,
    required int reviewCount,
    required int completedExchanges,
    required bool isSuspended,
    required DateTime createdAt,
  }) = _RelifeUserImpl;

  factory RelifeUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return RelifeUser(
      id: jsonSerialization['id'] as int?,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      passwordHash: jsonSerialization['passwordHash'] as String,
      passwordSalt: jsonSerialization['passwordSalt'] as String,
      name: jsonSerialization['name'] as String,
      bio: jsonSerialization['bio'] as String,
      organization: jsonSerialization['organization'] as String,
      role: jsonSerialization['role'] as String,
      accountIntent: jsonSerialization['accountIntent'] as String,
      locality: jsonSerialization['locality'] as String,
      city: jsonSerialization['city'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      interestsCsv: jsonSerialization['interestsCsv'] as String,
      isContactVerified: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isContactVerified'],
      ),
      isIdentityVerified: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isIdentityVerified'],
      ),
      averageRating: (jsonSerialization['averageRating'] as num).toDouble(),
      reviewCount: jsonSerialization['reviewCount'] as int,
      completedExchanges: jsonSerialization['completedExchanges'] as int,
      isSuspended: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSuspended'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RelifeUserTable();

  static const db = RelifeUserRepository._();

  @override
  int? id;

  String email;

  String? phone;

  String passwordHash;

  String passwordSalt;

  String name;

  String bio;

  String organization;

  String role;

  String accountIntent;

  String locality;

  String city;

  double latitude;

  double longitude;

  String interestsCsv;

  bool isContactVerified;

  bool isIdentityVerified;

  double averageRating;

  int reviewCount;

  int completedExchanges;

  bool isSuspended;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RelifeUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RelifeUser copyWith({
    int? id,
    String? email,
    String? phone,
    String? passwordHash,
    String? passwordSalt,
    String? name,
    String? bio,
    String? organization,
    String? role,
    String? accountIntent,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? interestsCsv,
    bool? isContactVerified,
    bool? isIdentityVerified,
    double? averageRating,
    int? reviewCount,
    int? completedExchanges,
    bool? isSuspended,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RelifeUser',
      if (id != null) 'id': id,
      'email': email,
      if (phone != null) 'phone': phone,
      'passwordHash': passwordHash,
      'passwordSalt': passwordSalt,
      'name': name,
      'bio': bio,
      'organization': organization,
      'role': role,
      'accountIntent': accountIntent,
      'locality': locality,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'interestsCsv': interestsCsv,
      'isContactVerified': isContactVerified,
      'isIdentityVerified': isIdentityVerified,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'completedExchanges': completedExchanges,
      'isSuspended': isSuspended,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static RelifeUserInclude include() {
    return RelifeUserInclude._();
  }

  static RelifeUserIncludeList includeList({
    _is.WhereExpressionBuilder<RelifeUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelifeUserTable>? orderBy,
    _is.OrderByListBuilder<RelifeUserTable>? orderByList,
    RelifeUserInclude? include,
  }) {
    return RelifeUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RelifeUser.t),
      orderByList: orderByList?.call(RelifeUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RelifeUserImpl extends RelifeUser {
  _RelifeUserImpl({
    int? id,
    required String email,
    String? phone,
    required String passwordHash,
    required String passwordSalt,
    required String name,
    required String bio,
    required String organization,
    required String role,
    required String accountIntent,
    required String locality,
    required String city,
    required double latitude,
    required double longitude,
    required String interestsCsv,
    required bool isContactVerified,
    required bool isIdentityVerified,
    required double averageRating,
    required int reviewCount,
    required int completedExchanges,
    required bool isSuspended,
    required DateTime createdAt,
  }) : super._(
         id: id,
         email: email,
         phone: phone,
         passwordHash: passwordHash,
         passwordSalt: passwordSalt,
         name: name,
         bio: bio,
         organization: organization,
         role: role,
         accountIntent: accountIntent,
         locality: locality,
         city: city,
         latitude: latitude,
         longitude: longitude,
         interestsCsv: interestsCsv,
         isContactVerified: isContactVerified,
         isIdentityVerified: isIdentityVerified,
         averageRating: averageRating,
         reviewCount: reviewCount,
         completedExchanges: completedExchanges,
         isSuspended: isSuspended,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RelifeUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RelifeUser copyWith({
    Object? id = _Undefined,
    String? email,
    Object? phone = _Undefined,
    String? passwordHash,
    String? passwordSalt,
    String? name,
    String? bio,
    String? organization,
    String? role,
    String? accountIntent,
    String? locality,
    String? city,
    double? latitude,
    double? longitude,
    String? interestsCsv,
    bool? isContactVerified,
    bool? isIdentityVerified,
    double? averageRating,
    int? reviewCount,
    int? completedExchanges,
    bool? isSuspended,
    DateTime? createdAt,
  }) {
    return RelifeUser(
      id: id is int? ? id : this.id,
      email: email ?? this.email,
      phone: phone is String? ? phone : this.phone,
      passwordHash: passwordHash ?? this.passwordHash,
      passwordSalt: passwordSalt ?? this.passwordSalt,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      organization: organization ?? this.organization,
      role: role ?? this.role,
      accountIntent: accountIntent ?? this.accountIntent,
      locality: locality ?? this.locality,
      city: city ?? this.city,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      interestsCsv: interestsCsv ?? this.interestsCsv,
      isContactVerified: isContactVerified ?? this.isContactVerified,
      isIdentityVerified: isIdentityVerified ?? this.isIdentityVerified,
      averageRating: averageRating ?? this.averageRating,
      reviewCount: reviewCount ?? this.reviewCount,
      completedExchanges: completedExchanges ?? this.completedExchanges,
      isSuspended: isSuspended ?? this.isSuspended,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RelifeUserUpdateTable extends _is.UpdateTable<RelifeUserTable> {
  RelifeUserUpdateTable(super.table);

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phone(String? value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> passwordHash(String value) => _is.ColumnValue(
    table.passwordHash,
    value,
  );

  _is.ColumnValue<String, String> passwordSalt(String value) => _is.ColumnValue(
    table.passwordSalt,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> bio(String value) => _is.ColumnValue(
    table.bio,
    value,
  );

  _is.ColumnValue<String, String> organization(String value) => _is.ColumnValue(
    table.organization,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> accountIntent(String value) =>
      _is.ColumnValue(
        table.accountIntent,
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

  _is.ColumnValue<String, String> interestsCsv(String value) => _is.ColumnValue(
    table.interestsCsv,
    value,
  );

  _is.ColumnValue<bool, bool> isContactVerified(bool value) => _is.ColumnValue(
    table.isContactVerified,
    value,
  );

  _is.ColumnValue<bool, bool> isIdentityVerified(bool value) => _is.ColumnValue(
    table.isIdentityVerified,
    value,
  );

  _is.ColumnValue<double, double> averageRating(double value) =>
      _is.ColumnValue(
        table.averageRating,
        value,
      );

  _is.ColumnValue<int, int> reviewCount(int value) => _is.ColumnValue(
    table.reviewCount,
    value,
  );

  _is.ColumnValue<int, int> completedExchanges(int value) => _is.ColumnValue(
    table.completedExchanges,
    value,
  );

  _is.ColumnValue<bool, bool> isSuspended(bool value) => _is.ColumnValue(
    table.isSuspended,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RelifeUserTable extends _is.Table<int?> {
  RelifeUserTable({super.tableRelation}) : super(tableName: 'relife_user') {
    updateTable = RelifeUserUpdateTable(this);
    email = _is.ColumnString(
      'email',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    passwordHash = _is.ColumnString(
      'passwordHash',
      this,
    );
    passwordSalt = _is.ColumnString(
      'passwordSalt',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    bio = _is.ColumnString(
      'bio',
      this,
    );
    organization = _is.ColumnString(
      'organization',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    accountIntent = _is.ColumnString(
      'accountIntent',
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
    interestsCsv = _is.ColumnString(
      'interestsCsv',
      this,
    );
    isContactVerified = _is.ColumnBool(
      'isContactVerified',
      this,
    );
    isIdentityVerified = _is.ColumnBool(
      'isIdentityVerified',
      this,
    );
    averageRating = _is.ColumnDouble(
      'averageRating',
      this,
    );
    reviewCount = _is.ColumnInt(
      'reviewCount',
      this,
    );
    completedExchanges = _is.ColumnInt(
      'completedExchanges',
      this,
    );
    isSuspended = _is.ColumnBool(
      'isSuspended',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RelifeUserUpdateTable updateTable;

  late final _is.ColumnString email;

  late final _is.ColumnString phone;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnString passwordSalt;

  late final _is.ColumnString name;

  late final _is.ColumnString bio;

  late final _is.ColumnString organization;

  late final _is.ColumnString role;

  late final _is.ColumnString accountIntent;

  late final _is.ColumnString locality;

  late final _is.ColumnString city;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnString interestsCsv;

  late final _is.ColumnBool isContactVerified;

  late final _is.ColumnBool isIdentityVerified;

  late final _is.ColumnDouble averageRating;

  late final _is.ColumnInt reviewCount;

  late final _is.ColumnInt completedExchanges;

  late final _is.ColumnBool isSuspended;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    email,
    phone,
    passwordHash,
    passwordSalt,
    name,
    bio,
    organization,
    role,
    accountIntent,
    locality,
    city,
    latitude,
    longitude,
    interestsCsv,
    isContactVerified,
    isIdentityVerified,
    averageRating,
    reviewCount,
    completedExchanges,
    isSuspended,
    createdAt,
  ];
}

class RelifeUserInclude extends _is.IncludeObject {
  RelifeUserInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RelifeUser.t;
}

class RelifeUserIncludeList extends _is.IncludeList {
  RelifeUserIncludeList._({
    _is.WhereExpressionBuilder<RelifeUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RelifeUser.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RelifeUser.t;
}

class RelifeUserRepository {
  const RelifeUserRepository._();

  /// Returns a list of [RelifeUser]s matching the given query parameters.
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
  Future<List<RelifeUser>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelifeUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelifeUserTable>? orderBy,
    _is.OrderByListBuilder<RelifeUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RelifeUser>(
      where: where?.call(RelifeUser.t),
      orderBy: orderBy?.call(RelifeUser.t),
      orderByList: orderByList?.call(RelifeUser.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RelifeUser]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RelifeUser.t`.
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
  _ida.Stream<List<RelifeUser>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelifeUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelifeUserTable>? orderBy,
    _is.OrderByListBuilder<RelifeUserTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RelifeUser>(
      where: where?.call(RelifeUser.t),
      orderBy: orderBy?.call(RelifeUser.t),
      orderByList: orderByList?.call(RelifeUser.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RelifeUser] matching the given query parameters.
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
  Future<RelifeUser?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelifeUserTable>? where,
    int? offset,
    _is.OrderByBuilder<RelifeUserTable>? orderBy,
    _is.OrderByListBuilder<RelifeUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RelifeUser>(
      where: where?.call(RelifeUser.t),
      orderBy: orderBy?.call(RelifeUser.t),
      orderByList: orderByList?.call(RelifeUser.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RelifeUser] by its [id] or null if no such row exists.
  Future<RelifeUser?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RelifeUser>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RelifeUser]s in the list and returns the inserted rows.
  ///
  /// The returned [RelifeUser]s will have their `id` fields set.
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
  Future<List<RelifeUser>> insert(
    _is.DatabaseSession session,
    List<RelifeUser> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RelifeUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RelifeUser] and returns the inserted row.
  ///
  /// The returned [RelifeUser] will have its `id` field set.
  Future<RelifeUser> insertRow(
    _is.DatabaseSession session,
    RelifeUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RelifeUser>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RelifeUser]s in the list and returns the resulting rows.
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
  /// The returned [RelifeUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RelifeUser>> upsert(
    _is.DatabaseSession session,
    List<RelifeUser> rows, {
    required _is.ColumnSelections<RelifeUserTable> conflictColumns,
    _is.ColumnSelections<RelifeUserTable>? updateColumns,
    _is.WhereExpressionBuilder<RelifeUserTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RelifeUser>(
      rows,
      conflictColumns: conflictColumns(RelifeUser.t),
      updateColumns: updateColumns?.call(RelifeUser.t),
      updateWhere: updateWhere?.call(RelifeUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RelifeUser] and returns the resulting row.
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
  /// The returned [RelifeUser] will have its `id` field set.
  Future<RelifeUser?> upsertRow(
    _is.DatabaseSession session,
    RelifeUser row, {
    required _is.ColumnSelections<RelifeUserTable> conflictColumns,
    _is.ColumnSelections<RelifeUserTable>? updateColumns,
    _is.WhereExpressionBuilder<RelifeUserTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RelifeUser>(
      row,
      conflictColumns: conflictColumns(RelifeUser.t),
      updateColumns: updateColumns?.call(RelifeUser.t),
      updateWhere: updateWhere?.call(RelifeUser.t),
      transaction: transaction,
    );
  }

  /// Updates all [RelifeUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RelifeUser>> update(
    _is.DatabaseSession session,
    List<RelifeUser> rows, {
    _is.ColumnSelections<RelifeUserTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RelifeUser>(
      rows,
      columns: columns?.call(RelifeUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RelifeUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RelifeUser> updateRow(
    _is.DatabaseSession session,
    RelifeUser row, {
    _is.ColumnSelections<RelifeUserTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RelifeUser>(
      row,
      columns: columns?.call(RelifeUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RelifeUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RelifeUser?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RelifeUserUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RelifeUser>(
      id,
      columnValues: columnValues(RelifeUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RelifeUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RelifeUser>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RelifeUserUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RelifeUserTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelifeUserTable>? orderBy,
    _is.OrderByListBuilder<RelifeUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RelifeUser>(
      columnValues: columnValues(RelifeUser.t.updateTable),
      where: where(RelifeUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RelifeUser.t),
      orderByList: orderByList?.call(RelifeUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RelifeUser]s in the list and returns the deleted rows.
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
  Future<List<RelifeUser>> delete(
    _is.DatabaseSession session,
    List<RelifeUser> rows, {
    _is.OrderByBuilder<RelifeUserTable>? orderBy,
    _is.OrderByListBuilder<RelifeUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RelifeUser>(
      rows,
      orderBy: orderBy?.call(RelifeUser.t),
      orderByList: orderByList?.call(RelifeUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RelifeUser].
  Future<RelifeUser> deleteRow(
    _is.DatabaseSession session,
    RelifeUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RelifeUser>(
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
  Future<List<RelifeUser>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RelifeUserTable> where,
    _is.OrderByBuilder<RelifeUserTable>? orderBy,
    _is.OrderByListBuilder<RelifeUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RelifeUser>(
      where: where(RelifeUser.t),
      orderBy: orderBy?.call(RelifeUser.t),
      orderByList: orderByList?.call(RelifeUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelifeUserTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RelifeUser>(
      where: where?.call(RelifeUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RelifeUser] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RelifeUserTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RelifeUser>(
      where: where(RelifeUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
