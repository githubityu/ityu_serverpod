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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class AdminLog
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  AdminLog._({
    this.id,
    required this.uuid,
    required this.adminId,
    required this.adminName,
    required this.method,
    required this.path,
    required this.ip,
    required this.statusCode,
    this.payload,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AdminLog({
    int? id,
    required String uuid,
    required String adminId,
    required String adminName,
    required String method,
    required String path,
    required String ip,
    required int statusCode,
    String? payload,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AdminLogImpl;

  factory AdminLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminLog(
      id: jsonSerialization['id'] as int?,
      uuid: jsonSerialization['uuid'] as String,
      adminId: jsonSerialization['adminId'] as String,
      adminName: jsonSerialization['adminName'] as String,
      method: jsonSerialization['method'] as String,
      path: jsonSerialization['path'] as String,
      ip: jsonSerialization['ip'] as String,
      statusCode: jsonSerialization['statusCode'] as int,
      payload: jsonSerialization['payload'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = AdminLogTable();

  static const db = AdminLogRepository._();

  @override
  int? id;

  String uuid;

  String adminId;

  String adminName;

  String method;

  String path;

  String ip;

  int statusCode;

  String? payload;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [AdminLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AdminLog copyWith({
    int? id,
    String? uuid,
    String? adminId,
    String? adminName,
    String? method,
    String? path,
    String? ip,
    int? statusCode,
    String? payload,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminLog',
      if (id != null) 'id': id,
      'uuid': uuid,
      'adminId': adminId,
      'adminName': adminName,
      'method': method,
      'path': path,
      'ip': ip,
      'statusCode': statusCode,
      if (payload != null) 'payload': payload,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminLog',
      if (id != null) 'id': id,
      'uuid': uuid,
      'adminId': adminId,
      'adminName': adminName,
      'method': method,
      'path': path,
      'ip': ip,
      'statusCode': statusCode,
      if (payload != null) 'payload': payload,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AdminLogInclude include() {
    return AdminLogInclude._();
  }

  static AdminLogIncludeList includeList({
    _i1.WhereExpressionBuilder<AdminLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AdminLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AdminLogTable>? orderByList,
    AdminLogInclude? include,
  }) {
    return AdminLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminLog.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AdminLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminLogImpl extends AdminLog {
  _AdminLogImpl({
    int? id,
    required String uuid,
    required String adminId,
    required String adminName,
    required String method,
    required String path,
    required String ip,
    required int statusCode,
    String? payload,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         uuid: uuid,
         adminId: adminId,
         adminName: adminName,
         method: method,
         path: path,
         ip: ip,
         statusCode: statusCode,
         payload: payload,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AdminLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AdminLog copyWith({
    Object? id = _Undefined,
    String? uuid,
    String? adminId,
    String? adminName,
    String? method,
    String? path,
    String? ip,
    int? statusCode,
    Object? payload = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AdminLog(
      id: id is int? ? id : this.id,
      uuid: uuid ?? this.uuid,
      adminId: adminId ?? this.adminId,
      adminName: adminName ?? this.adminName,
      method: method ?? this.method,
      path: path ?? this.path,
      ip: ip ?? this.ip,
      statusCode: statusCode ?? this.statusCode,
      payload: payload is String? ? payload : this.payload,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AdminLogUpdateTable extends _i1.UpdateTable<AdminLogTable> {
  AdminLogUpdateTable(super.table);

  _i1.ColumnValue<String, String> uuid(String value) => _i1.ColumnValue(
    table.uuid,
    value,
  );

  _i1.ColumnValue<String, String> adminId(String value) => _i1.ColumnValue(
    table.adminId,
    value,
  );

  _i1.ColumnValue<String, String> adminName(String value) => _i1.ColumnValue(
    table.adminName,
    value,
  );

  _i1.ColumnValue<String, String> method(String value) => _i1.ColumnValue(
    table.method,
    value,
  );

  _i1.ColumnValue<String, String> path(String value) => _i1.ColumnValue(
    table.path,
    value,
  );

  _i1.ColumnValue<String, String> ip(String value) => _i1.ColumnValue(
    table.ip,
    value,
  );

  _i1.ColumnValue<int, int> statusCode(int value) => _i1.ColumnValue(
    table.statusCode,
    value,
  );

  _i1.ColumnValue<String, String> payload(String? value) => _i1.ColumnValue(
    table.payload,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class AdminLogTable extends _i1.Table<int?> {
  AdminLogTable({super.tableRelation}) : super(tableName: 'admin_log') {
    updateTable = AdminLogUpdateTable(this);
    uuid = _i1.ColumnString(
      'uuid',
      this,
    );
    adminId = _i1.ColumnString(
      'adminId',
      this,
    );
    adminName = _i1.ColumnString(
      'adminName',
      this,
    );
    method = _i1.ColumnString(
      'method',
      this,
    );
    path = _i1.ColumnString(
      'path',
      this,
    );
    ip = _i1.ColumnString(
      'ip',
      this,
    );
    statusCode = _i1.ColumnInt(
      'statusCode',
      this,
    );
    payload = _i1.ColumnString(
      'payload',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final AdminLogUpdateTable updateTable;

  late final _i1.ColumnString uuid;

  late final _i1.ColumnString adminId;

  late final _i1.ColumnString adminName;

  late final _i1.ColumnString method;

  late final _i1.ColumnString path;

  late final _i1.ColumnString ip;

  late final _i1.ColumnInt statusCode;

  late final _i1.ColumnString payload;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    uuid,
    adminId,
    adminName,
    method,
    path,
    ip,
    statusCode,
    payload,
    createdAt,
    updatedAt,
  ];
}

class AdminLogInclude extends _i1.IncludeObject {
  AdminLogInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => AdminLog.t;
}

class AdminLogIncludeList extends _i1.IncludeList {
  AdminLogIncludeList._({
    _i1.WhereExpressionBuilder<AdminLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AdminLog.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AdminLog.t;
}

class AdminLogRepository {
  const AdminLogRepository._();

  /// Returns a list of [AdminLog]s matching the given query parameters.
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
  Future<List<AdminLog>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AdminLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AdminLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AdminLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<AdminLog>(
      where: where?.call(AdminLog.t),
      orderBy: orderBy?.call(AdminLog.t),
      orderByList: orderByList?.call(AdminLog.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [AdminLog] matching the given query parameters.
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
  Future<AdminLog?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AdminLogTable>? where,
    int? offset,
    _i1.OrderByBuilder<AdminLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AdminLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<AdminLog>(
      where: where?.call(AdminLog.t),
      orderBy: orderBy?.call(AdminLog.t),
      orderByList: orderByList?.call(AdminLog.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [AdminLog] by its [id] or null if no such row exists.
  Future<AdminLog?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<AdminLog>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [AdminLog]s in the list and returns the inserted rows.
  ///
  /// The returned [AdminLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<AdminLog>> insert(
    _i1.Session session,
    List<AdminLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<AdminLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [AdminLog] and returns the inserted row.
  ///
  /// The returned [AdminLog] will have its `id` field set.
  Future<AdminLog> insertRow(
    _i1.Session session,
    AdminLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AdminLog>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AdminLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AdminLog>> update(
    _i1.Session session,
    List<AdminLog> rows, {
    _i1.ColumnSelections<AdminLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AdminLog>(
      rows,
      columns: columns?.call(AdminLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AdminLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AdminLog> updateRow(
    _i1.Session session,
    AdminLog row, {
    _i1.ColumnSelections<AdminLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AdminLog>(
      row,
      columns: columns?.call(AdminLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AdminLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AdminLog?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<AdminLogUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AdminLog>(
      id,
      columnValues: columnValues(AdminLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AdminLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AdminLog>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<AdminLogUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AdminLogTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AdminLogTable>? orderBy,
    _i1.OrderByListBuilder<AdminLogTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AdminLog>(
      columnValues: columnValues(AdminLog.t.updateTable),
      where: where(AdminLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminLog.t),
      orderByList: orderByList?.call(AdminLog.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AdminLog]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AdminLog>> delete(
    _i1.Session session,
    List<AdminLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AdminLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AdminLog].
  Future<AdminLog> deleteRow(
    _i1.Session session,
    AdminLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AdminLog>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AdminLog>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AdminLogTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AdminLog>(
      where: where(AdminLog.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AdminLogTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AdminLog>(
      where: where?.call(AdminLog.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
