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

abstract class ApiKey implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ApiKey._({
    this.id,
    required this.uuid,
    required this.keyValue,
    required this.clientName,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
  }) : isActive = isActive ?? true;

  factory ApiKey({
    int? id,
    required String uuid,
    required String keyValue,
    required String clientName,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ApiKeyImpl;

  factory ApiKey.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApiKey(
      id: jsonSerialization['id'] as int?,
      uuid: jsonSerialization['uuid'] as String,
      keyValue: jsonSerialization['keyValue'] as String,
      clientName: jsonSerialization['clientName'] as String,
      isActive: jsonSerialization['isActive'] as bool?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ApiKeyTable();

  static const db = ApiKeyRepository._();

  @override
  int? id;

  String uuid;

  String keyValue;

  String clientName;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ApiKey]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ApiKey copyWith({
    int? id,
    String? uuid,
    String? keyValue,
    String? clientName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ApiKey',
      if (id != null) 'id': id,
      'uuid': uuid,
      'keyValue': keyValue,
      'clientName': clientName,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ApiKey',
      if (id != null) 'id': id,
      'uuid': uuid,
      'keyValue': keyValue,
      'clientName': clientName,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ApiKeyInclude include() {
    return ApiKeyInclude._();
  }

  static ApiKeyIncludeList includeList({
    _i1.WhereExpressionBuilder<ApiKeyTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ApiKeyTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ApiKeyTable>? orderByList,
    ApiKeyInclude? include,
  }) {
    return ApiKeyIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ApiKey.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ApiKey.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApiKeyImpl extends ApiKey {
  _ApiKeyImpl({
    int? id,
    required String uuid,
    required String keyValue,
    required String clientName,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         uuid: uuid,
         keyValue: keyValue,
         clientName: clientName,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ApiKey]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ApiKey copyWith({
    Object? id = _Undefined,
    String? uuid,
    String? keyValue,
    String? clientName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ApiKey(
      id: id is int? ? id : this.id,
      uuid: uuid ?? this.uuid,
      keyValue: keyValue ?? this.keyValue,
      clientName: clientName ?? this.clientName,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ApiKeyUpdateTable extends _i1.UpdateTable<ApiKeyTable> {
  ApiKeyUpdateTable(super.table);

  _i1.ColumnValue<String, String> uuid(String value) => _i1.ColumnValue(
    table.uuid,
    value,
  );

  _i1.ColumnValue<String, String> keyValue(String value) => _i1.ColumnValue(
    table.keyValue,
    value,
  );

  _i1.ColumnValue<String, String> clientName(String value) => _i1.ColumnValue(
    table.clientName,
    value,
  );

  _i1.ColumnValue<bool, bool> isActive(bool value) => _i1.ColumnValue(
    table.isActive,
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

class ApiKeyTable extends _i1.Table<int?> {
  ApiKeyTable({super.tableRelation}) : super(tableName: 'api_key') {
    updateTable = ApiKeyUpdateTable(this);
    uuid = _i1.ColumnString(
      'uuid',
      this,
    );
    keyValue = _i1.ColumnString(
      'keyValue',
      this,
    );
    clientName = _i1.ColumnString(
      'clientName',
      this,
    );
    isActive = _i1.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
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

  late final ApiKeyUpdateTable updateTable;

  late final _i1.ColumnString uuid;

  late final _i1.ColumnString keyValue;

  late final _i1.ColumnString clientName;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    uuid,
    keyValue,
    clientName,
    isActive,
    createdAt,
    updatedAt,
  ];
}

class ApiKeyInclude extends _i1.IncludeObject {
  ApiKeyInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ApiKey.t;
}

class ApiKeyIncludeList extends _i1.IncludeList {
  ApiKeyIncludeList._({
    _i1.WhereExpressionBuilder<ApiKeyTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ApiKey.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ApiKey.t;
}

class ApiKeyRepository {
  const ApiKeyRepository._();

  /// Returns a list of [ApiKey]s matching the given query parameters.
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
  Future<List<ApiKey>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ApiKeyTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ApiKeyTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ApiKeyTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ApiKey>(
      where: where?.call(ApiKey.t),
      orderBy: orderBy?.call(ApiKey.t),
      orderByList: orderByList?.call(ApiKey.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [ApiKey] matching the given query parameters.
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
  Future<ApiKey?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ApiKeyTable>? where,
    int? offset,
    _i1.OrderByBuilder<ApiKeyTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ApiKeyTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ApiKey>(
      where: where?.call(ApiKey.t),
      orderBy: orderBy?.call(ApiKey.t),
      orderByList: orderByList?.call(ApiKey.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [ApiKey] by its [id] or null if no such row exists.
  Future<ApiKey?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ApiKey>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [ApiKey]s in the list and returns the inserted rows.
  ///
  /// The returned [ApiKey]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ApiKey>> insert(
    _i1.Session session,
    List<ApiKey> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ApiKey>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ApiKey] and returns the inserted row.
  ///
  /// The returned [ApiKey] will have its `id` field set.
  Future<ApiKey> insertRow(
    _i1.Session session,
    ApiKey row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ApiKey>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ApiKey]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ApiKey>> update(
    _i1.Session session,
    List<ApiKey> rows, {
    _i1.ColumnSelections<ApiKeyTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ApiKey>(
      rows,
      columns: columns?.call(ApiKey.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ApiKey]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ApiKey> updateRow(
    _i1.Session session,
    ApiKey row, {
    _i1.ColumnSelections<ApiKeyTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ApiKey>(
      row,
      columns: columns?.call(ApiKey.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ApiKey] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ApiKey?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ApiKeyUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ApiKey>(
      id,
      columnValues: columnValues(ApiKey.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ApiKey]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ApiKey>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ApiKeyUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ApiKeyTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ApiKeyTable>? orderBy,
    _i1.OrderByListBuilder<ApiKeyTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ApiKey>(
      columnValues: columnValues(ApiKey.t.updateTable),
      where: where(ApiKey.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ApiKey.t),
      orderByList: orderByList?.call(ApiKey.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ApiKey]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ApiKey>> delete(
    _i1.Session session,
    List<ApiKey> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ApiKey>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ApiKey].
  Future<ApiKey> deleteRow(
    _i1.Session session,
    ApiKey row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ApiKey>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ApiKey>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ApiKeyTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ApiKey>(
      where: where(ApiKey.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ApiKeyTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ApiKey>(
      where: where?.call(ApiKey.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
