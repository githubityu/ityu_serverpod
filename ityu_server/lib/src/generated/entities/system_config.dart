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

abstract class SystemConfig
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  SystemConfig._({
    this.id,
    required this.configKey,
    required this.configValue,
    this.description,
  });

  factory SystemConfig({
    int? id,
    required String configKey,
    required String configValue,
    String? description,
  }) = _SystemConfigImpl;

  factory SystemConfig.fromJson(Map<String, dynamic> jsonSerialization) {
    return SystemConfig(
      id: jsonSerialization['id'] as int?,
      configKey: jsonSerialization['configKey'] as String,
      configValue: jsonSerialization['configValue'] as String,
      description: jsonSerialization['description'] as String?,
    );
  }

  static final t = SystemConfigTable();

  static const db = SystemConfigRepository._();

  @override
  int? id;

  String configKey;

  String configValue;

  String? description;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SystemConfig copyWith({
    int? id,
    String? configKey,
    String? configValue,
    String? description,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SystemConfig',
      if (id != null) 'id': id,
      'configKey': configKey,
      'configValue': configValue,
      if (description != null) 'description': description,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SystemConfig',
      if (id != null) 'id': id,
      'configKey': configKey,
      'configValue': configValue,
      if (description != null) 'description': description,
    };
  }

  static SystemConfigInclude include() {
    return SystemConfigInclude._();
  }

  static SystemConfigIncludeList includeList({
    _i1.WhereExpressionBuilder<SystemConfigTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SystemConfigTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SystemConfigTable>? orderByList,
    SystemConfigInclude? include,
  }) {
    return SystemConfigIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SystemConfig.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SystemConfig.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SystemConfigImpl extends SystemConfig {
  _SystemConfigImpl({
    int? id,
    required String configKey,
    required String configValue,
    String? description,
  }) : super._(
         id: id,
         configKey: configKey,
         configValue: configValue,
         description: description,
       );

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SystemConfig copyWith({
    Object? id = _Undefined,
    String? configKey,
    String? configValue,
    Object? description = _Undefined,
  }) {
    return SystemConfig(
      id: id is int? ? id : this.id,
      configKey: configKey ?? this.configKey,
      configValue: configValue ?? this.configValue,
      description: description is String? ? description : this.description,
    );
  }
}

class SystemConfigUpdateTable extends _i1.UpdateTable<SystemConfigTable> {
  SystemConfigUpdateTable(super.table);

  _i1.ColumnValue<String, String> configKey(String value) => _i1.ColumnValue(
    table.configKey,
    value,
  );

  _i1.ColumnValue<String, String> configValue(String value) => _i1.ColumnValue(
    table.configValue,
    value,
  );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
    value,
  );
}

class SystemConfigTable extends _i1.Table<int?> {
  SystemConfigTable({super.tableRelation}) : super(tableName: 'system_config') {
    updateTable = SystemConfigUpdateTable(this);
    configKey = _i1.ColumnString(
      'configKey',
      this,
    );
    configValue = _i1.ColumnString(
      'configValue',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
  }

  late final SystemConfigUpdateTable updateTable;

  late final _i1.ColumnString configKey;

  late final _i1.ColumnString configValue;

  late final _i1.ColumnString description;

  @override
  List<_i1.Column> get columns => [
    id,
    configKey,
    configValue,
    description,
  ];
}

class SystemConfigInclude extends _i1.IncludeObject {
  SystemConfigInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => SystemConfig.t;
}

class SystemConfigIncludeList extends _i1.IncludeList {
  SystemConfigIncludeList._({
    _i1.WhereExpressionBuilder<SystemConfigTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SystemConfig.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => SystemConfig.t;
}

class SystemConfigRepository {
  const SystemConfigRepository._();

  /// Returns a list of [SystemConfig]s matching the given query parameters.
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
  Future<List<SystemConfig>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SystemConfigTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SystemConfigTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SystemConfigTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SystemConfig>(
      where: where?.call(SystemConfig.t),
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [SystemConfig] matching the given query parameters.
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
  Future<SystemConfig?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SystemConfigTable>? where,
    int? offset,
    _i1.OrderByBuilder<SystemConfigTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SystemConfigTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SystemConfig>(
      where: where?.call(SystemConfig.t),
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [SystemConfig] by its [id] or null if no such row exists.
  Future<SystemConfig?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SystemConfig>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [SystemConfig]s in the list and returns the inserted rows.
  ///
  /// The returned [SystemConfig]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<SystemConfig>> insert(
    _i1.Session session,
    List<SystemConfig> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SystemConfig>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [SystemConfig] and returns the inserted row.
  ///
  /// The returned [SystemConfig] will have its `id` field set.
  Future<SystemConfig> insertRow(
    _i1.Session session,
    SystemConfig row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SystemConfig>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SystemConfig]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SystemConfig>> update(
    _i1.Session session,
    List<SystemConfig> rows, {
    _i1.ColumnSelections<SystemConfigTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SystemConfig>(
      rows,
      columns: columns?.call(SystemConfig.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SystemConfig]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SystemConfig> updateRow(
    _i1.Session session,
    SystemConfig row, {
    _i1.ColumnSelections<SystemConfigTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SystemConfig>(
      row,
      columns: columns?.call(SystemConfig.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SystemConfig] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SystemConfig?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<SystemConfigUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<SystemConfig>(
      id,
      columnValues: columnValues(SystemConfig.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SystemConfig]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<SystemConfig>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<SystemConfigUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<SystemConfigTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SystemConfigTable>? orderBy,
    _i1.OrderByListBuilder<SystemConfigTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<SystemConfig>(
      columnValues: columnValues(SystemConfig.t.updateTable),
      where: where(SystemConfig.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [SystemConfig]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SystemConfig>> delete(
    _i1.Session session,
    List<SystemConfig> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SystemConfig>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SystemConfig].
  Future<SystemConfig> deleteRow(
    _i1.Session session,
    SystemConfig row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SystemConfig>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SystemConfig>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SystemConfigTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SystemConfig>(
      where: where(SystemConfig.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SystemConfigTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SystemConfig>(
      where: where?.call(SystemConfig.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
