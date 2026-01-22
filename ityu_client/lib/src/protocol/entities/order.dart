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
import '../entities/app_user.dart' as _i2;
import '../entities/tenant.dart' as _i3;
import '../entities/order_status.dart' as _i4;
import 'package:ityu_client/src/protocol/protocol.dart' as _i5;

abstract class Order implements _i1.SerializableModel {
  Order._({
    this.id,
    required this.uuid,
    required this.userId,
    int? tenantId,
    this.user,
    this.tenant,
    required this.outTradeNo,
    this.transactionId,
    required this.amount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  }) : tenantId = tenantId ?? 1;

  factory Order({
    int? id,
    required String uuid,
    required int userId,
    int? tenantId,
    _i2.AppUser? user,
    _i3.Tenant? tenant,
    required String outTradeNo,
    String? transactionId,
    required int amount,
    required _i4.OrderStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OrderImpl;

  factory Order.fromJson(Map<String, dynamic> jsonSerialization) {
    return Order(
      id: jsonSerialization['id'] as int?,
      uuid: jsonSerialization['uuid'] as String,
      userId: jsonSerialization['userId'] as int,
      tenantId: jsonSerialization['tenantId'] as int?,
      user: jsonSerialization['user'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.AppUser>(jsonSerialization['user']),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.Tenant>(jsonSerialization['tenant']),
      outTradeNo: jsonSerialization['outTradeNo'] as String,
      transactionId: jsonSerialization['transactionId'] as String?,
      amount: jsonSerialization['amount'] as int,
      status: _i4.OrderStatus.fromJson((jsonSerialization['status'] as String)),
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

  int userId;

  int tenantId;

  _i2.AppUser? user;

  _i3.Tenant? tenant;

  String outTradeNo;

  String? transactionId;

  int amount;

  _i4.OrderStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Order copyWith({
    int? id,
    String? uuid,
    int? userId,
    int? tenantId,
    _i2.AppUser? user,
    _i3.Tenant? tenant,
    String? outTradeNo,
    String? transactionId,
    int? amount,
    _i4.OrderStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'uuid': uuid,
      'userId': userId,
      'tenantId': tenantId,
      if (user != null) 'user': user?.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'outTradeNo': outTradeNo,
      if (transactionId != null) 'transactionId': transactionId,
      'amount': amount,
      'status': status.toJson(),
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

class _OrderImpl extends Order {
  _OrderImpl({
    int? id,
    required String uuid,
    required int userId,
    int? tenantId,
    _i2.AppUser? user,
    _i3.Tenant? tenant,
    required String outTradeNo,
    String? transactionId,
    required int amount,
    required _i4.OrderStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         uuid: uuid,
         userId: userId,
         tenantId: tenantId,
         user: user,
         tenant: tenant,
         outTradeNo: outTradeNo,
         transactionId: transactionId,
         amount: amount,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Order copyWith({
    Object? id = _Undefined,
    String? uuid,
    int? userId,
    int? tenantId,
    Object? user = _Undefined,
    Object? tenant = _Undefined,
    String? outTradeNo,
    Object? transactionId = _Undefined,
    int? amount,
    _i4.OrderStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Order(
      id: id is int? ? id : this.id,
      uuid: uuid ?? this.uuid,
      userId: userId ?? this.userId,
      tenantId: tenantId ?? this.tenantId,
      user: user is _i2.AppUser? ? user : this.user?.copyWith(),
      tenant: tenant is _i3.Tenant? ? tenant : this.tenant?.copyWith(),
      outTradeNo: outTradeNo ?? this.outTradeNo,
      transactionId: transactionId is String?
          ? transactionId
          : this.transactionId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
