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
import '../entities/app_role.dart' as _i2;
import '../entities/tenant.dart' as _i3;
import '../entities/app_user.dart' as _i4;
import 'package:ityu_client/src/protocol/protocol.dart' as _i5;

abstract class Member implements _i1.SerializableModel {
  Member._({
    this.id,
    required this.tenantId,
    required this.userId,
    required this.role,
    this.tenant,
    this.user,
  });

  factory Member({
    int? id,
    required int tenantId,
    required int userId,
    required _i2.AppRole role,
    _i3.Tenant? tenant,
    _i4.AppUser? user,
  }) = _MemberImpl;

  factory Member.fromJson(Map<String, dynamic> jsonSerialization) {
    return Member(
      id: jsonSerialization['id'] as int?,
      tenantId: jsonSerialization['tenantId'] as int,
      userId: jsonSerialization['userId'] as int,
      role: _i2.AppRole.fromJson((jsonSerialization['role'] as String)),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.Tenant>(jsonSerialization['tenant']),
      user: jsonSerialization['user'] == null
          ? null
          : _i5.Protocol().deserialize<_i4.AppUser>(jsonSerialization['user']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int tenantId;

  int userId;

  _i2.AppRole role;

  _i3.Tenant? tenant;

  _i4.AppUser? user;

  /// Returns a shallow copy of this [Member]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Member copyWith({
    int? id,
    int? tenantId,
    int? userId,
    _i2.AppRole? role,
    _i3.Tenant? tenant,
    _i4.AppUser? user,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Member',
      if (id != null) 'id': id,
      'tenantId': tenantId,
      'userId': userId,
      'role': role.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (user != null) 'user': user?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemberImpl extends Member {
  _MemberImpl({
    int? id,
    required int tenantId,
    required int userId,
    required _i2.AppRole role,
    _i3.Tenant? tenant,
    _i4.AppUser? user,
  }) : super._(
         id: id,
         tenantId: tenantId,
         userId: userId,
         role: role,
         tenant: tenant,
         user: user,
       );

  /// Returns a shallow copy of this [Member]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Member copyWith({
    Object? id = _Undefined,
    int? tenantId,
    int? userId,
    _i2.AppRole? role,
    Object? tenant = _Undefined,
    Object? user = _Undefined,
  }) {
    return Member(
      id: id is int? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      tenant: tenant is _i3.Tenant? ? tenant : this.tenant?.copyWith(),
      user: user is _i4.AppUser? ? user : this.user?.copyWith(),
    );
  }
}
