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
import 'dtos/login_response.dart' as _i2;
import 'dtos/play_item.dart' as _i3;
import 'dtos/video_item.dart' as _i4;
import 'entities/admin_log.dart' as _i5;
import 'entities/api_key.dart' as _i6;
import 'entities/app_role.dart' as _i7;
import 'entities/app_user.dart' as _i8;
import 'entities/member.dart' as _i9;
import 'entities/order.dart' as _i10;
import 'entities/order_status.dart' as _i11;
import 'entities/system_config.dart' as _i12;
import 'entities/tenant.dart' as _i13;
import 'exceptions/app_exception.dart' as _i14;
import 'greetings/greeting.dart' as _i15;
import 'simple_data.dart' as _i16;
import 'package:ityu_client/src/protocol/entities/api_key.dart' as _i17;
import 'package:ityu_client/src/protocol/entities/app_user.dart' as _i18;
import 'package:ityu_client/src/protocol/entities/order.dart' as _i19;
import 'package:ityu_client/src/protocol/dtos/video_item.dart' as _i20;
import 'dart:typed_data' as _i21;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i22;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i23;
export 'dtos/login_response.dart';
export 'dtos/play_item.dart';
export 'dtos/video_item.dart';
export 'entities/admin_log.dart';
export 'entities/api_key.dart';
export 'entities/app_role.dart';
export 'entities/app_user.dart';
export 'entities/member.dart';
export 'entities/order.dart';
export 'entities/order_status.dart';
export 'entities/system_config.dart';
export 'entities/tenant.dart';
export 'exceptions/app_exception.dart';
export 'greetings/greeting.dart';
export 'simple_data.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.LoginResponse) {
      return _i2.LoginResponse.fromJson(data) as T;
    }
    if (t == _i3.PlayItem) {
      return _i3.PlayItem.fromJson(data) as T;
    }
    if (t == _i4.VideoItem) {
      return _i4.VideoItem.fromJson(data) as T;
    }
    if (t == _i5.AdminLog) {
      return _i5.AdminLog.fromJson(data) as T;
    }
    if (t == _i6.ApiKey) {
      return _i6.ApiKey.fromJson(data) as T;
    }
    if (t == _i7.AppRole) {
      return _i7.AppRole.fromJson(data) as T;
    }
    if (t == _i8.AppUser) {
      return _i8.AppUser.fromJson(data) as T;
    }
    if (t == _i9.Member) {
      return _i9.Member.fromJson(data) as T;
    }
    if (t == _i10.Order) {
      return _i10.Order.fromJson(data) as T;
    }
    if (t == _i11.OrderStatus) {
      return _i11.OrderStatus.fromJson(data) as T;
    }
    if (t == _i12.SystemConfig) {
      return _i12.SystemConfig.fromJson(data) as T;
    }
    if (t == _i13.Tenant) {
      return _i13.Tenant.fromJson(data) as T;
    }
    if (t == _i14.AppException) {
      return _i14.AppException.fromJson(data) as T;
    }
    if (t == _i15.Greeting) {
      return _i15.Greeting.fromJson(data) as T;
    }
    if (t == _i16.SimpleData) {
      return _i16.SimpleData.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.LoginResponse?>()) {
      return (data != null ? _i2.LoginResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.PlayItem?>()) {
      return (data != null ? _i3.PlayItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.VideoItem?>()) {
      return (data != null ? _i4.VideoItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.AdminLog?>()) {
      return (data != null ? _i5.AdminLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.ApiKey?>()) {
      return (data != null ? _i6.ApiKey.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.AppRole?>()) {
      return (data != null ? _i7.AppRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.AppUser?>()) {
      return (data != null ? _i8.AppUser.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Member?>()) {
      return (data != null ? _i9.Member.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Order?>()) {
      return (data != null ? _i10.Order.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.OrderStatus?>()) {
      return (data != null ? _i11.OrderStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.SystemConfig?>()) {
      return (data != null ? _i12.SystemConfig.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Tenant?>()) {
      return (data != null ? _i13.Tenant.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.AppException?>()) {
      return (data != null ? _i14.AppException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Greeting?>()) {
      return (data != null ? _i15.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.SimpleData?>()) {
      return (data != null ? _i16.SimpleData.fromJson(data) : null) as T;
    }
    if (t == List<_i9.Member>) {
      return (data as List).map((e) => deserialize<_i9.Member>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i9.Member>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i9.Member>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i17.ApiKey>) {
      return (data as List).map((e) => deserialize<_i17.ApiKey>(e)).toList()
          as T;
    }
    if (t == List<_i18.AppUser>) {
      return (data as List).map((e) => deserialize<_i18.AppUser>(e)).toList()
          as T;
    }
    if (t == List<_i19.Order>) {
      return (data as List).map((e) => deserialize<_i19.Order>(e)).toList()
          as T;
    }
    if (t == List<_i20.VideoItem>) {
      return (data as List).map((e) => deserialize<_i20.VideoItem>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i21.ByteData>) {
      return (data as List).map((e) => deserialize<_i21.ByteData>(e)).toList()
          as T;
    }
    try {
      return _i22.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i23.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.LoginResponse => 'LoginResponse',
      _i3.PlayItem => 'PlayItem',
      _i4.VideoItem => 'VideoItem',
      _i5.AdminLog => 'AdminLog',
      _i6.ApiKey => 'ApiKey',
      _i7.AppRole => 'AppRole',
      _i8.AppUser => 'AppUser',
      _i9.Member => 'Member',
      _i10.Order => 'Order',
      _i11.OrderStatus => 'OrderStatus',
      _i12.SystemConfig => 'SystemConfig',
      _i13.Tenant => 'Tenant',
      _i14.AppException => 'AppException',
      _i15.Greeting => 'Greeting',
      _i16.SimpleData => 'SimpleData',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('ityu.', '');
    }

    switch (data) {
      case _i2.LoginResponse():
        return 'LoginResponse';
      case _i3.PlayItem():
        return 'PlayItem';
      case _i4.VideoItem():
        return 'VideoItem';
      case _i5.AdminLog():
        return 'AdminLog';
      case _i6.ApiKey():
        return 'ApiKey';
      case _i7.AppRole():
        return 'AppRole';
      case _i8.AppUser():
        return 'AppUser';
      case _i9.Member():
        return 'Member';
      case _i10.Order():
        return 'Order';
      case _i11.OrderStatus():
        return 'OrderStatus';
      case _i12.SystemConfig():
        return 'SystemConfig';
      case _i13.Tenant():
        return 'Tenant';
      case _i14.AppException():
        return 'AppException';
      case _i15.Greeting():
        return 'Greeting';
      case _i16.SimpleData():
        return 'SimpleData';
    }
    className = _i22.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i23.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'LoginResponse') {
      return deserialize<_i2.LoginResponse>(data['data']);
    }
    if (dataClassName == 'PlayItem') {
      return deserialize<_i3.PlayItem>(data['data']);
    }
    if (dataClassName == 'VideoItem') {
      return deserialize<_i4.VideoItem>(data['data']);
    }
    if (dataClassName == 'AdminLog') {
      return deserialize<_i5.AdminLog>(data['data']);
    }
    if (dataClassName == 'ApiKey') {
      return deserialize<_i6.ApiKey>(data['data']);
    }
    if (dataClassName == 'AppRole') {
      return deserialize<_i7.AppRole>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_i8.AppUser>(data['data']);
    }
    if (dataClassName == 'Member') {
      return deserialize<_i9.Member>(data['data']);
    }
    if (dataClassName == 'Order') {
      return deserialize<_i10.Order>(data['data']);
    }
    if (dataClassName == 'OrderStatus') {
      return deserialize<_i11.OrderStatus>(data['data']);
    }
    if (dataClassName == 'SystemConfig') {
      return deserialize<_i12.SystemConfig>(data['data']);
    }
    if (dataClassName == 'Tenant') {
      return deserialize<_i13.Tenant>(data['data']);
    }
    if (dataClassName == 'AppException') {
      return deserialize<_i14.AppException>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i15.Greeting>(data['data']);
    }
    if (dataClassName == 'SimpleData') {
      return deserialize<_i16.SimpleData>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i22.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i23.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i22.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i23.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
