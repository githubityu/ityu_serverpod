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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class AdminLog implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
