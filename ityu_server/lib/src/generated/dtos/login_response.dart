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
import '../entities/app_user.dart' as _i2;
import '../entities/member.dart' as _i3;
import 'package:ityu_server/src/generated/protocol.dart' as _i4;

abstract class LoginResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  LoginResponse._({
    required this.token,
    required this.tokenExpiresAt,
    this.refreshToken,
    required this.userInfo,
    this.members,
  });

  factory LoginResponse({
    required String token,
    required DateTime tokenExpiresAt,
    String? refreshToken,
    required _i2.AppUser userInfo,
    List<_i3.Member>? members,
  }) = _LoginResponseImpl;

  factory LoginResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoginResponse(
      token: jsonSerialization['token'] as String,
      tokenExpiresAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['tokenExpiresAt'],
      ),
      refreshToken: jsonSerialization['refreshToken'] as String?,
      userInfo: _i4.Protocol().deserialize<_i2.AppUser>(
        jsonSerialization['userInfo'],
      ),
      members: jsonSerialization['members'] == null
          ? null
          : _i4.Protocol().deserialize<List<_i3.Member>>(
              jsonSerialization['members'],
            ),
    );
  }

  String token;

  DateTime tokenExpiresAt;

  String? refreshToken;

  _i2.AppUser userInfo;

  List<_i3.Member>? members;

  /// Returns a shallow copy of this [LoginResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LoginResponse copyWith({
    String? token,
    DateTime? tokenExpiresAt,
    String? refreshToken,
    _i2.AppUser? userInfo,
    List<_i3.Member>? members,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoginResponse',
      'token': token,
      'tokenExpiresAt': tokenExpiresAt.toJson(),
      if (refreshToken != null) 'refreshToken': refreshToken,
      'userInfo': userInfo.toJson(),
      if (members != null)
        'members': members?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LoginResponse',
      'token': token,
      'tokenExpiresAt': tokenExpiresAt.toJson(),
      if (refreshToken != null) 'refreshToken': refreshToken,
      'userInfo': userInfo.toJsonForProtocol(),
      if (members != null)
        'members': members?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoginResponseImpl extends LoginResponse {
  _LoginResponseImpl({
    required String token,
    required DateTime tokenExpiresAt,
    String? refreshToken,
    required _i2.AppUser userInfo,
    List<_i3.Member>? members,
  }) : super._(
         token: token,
         tokenExpiresAt: tokenExpiresAt,
         refreshToken: refreshToken,
         userInfo: userInfo,
         members: members,
       );

  /// Returns a shallow copy of this [LoginResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LoginResponse copyWith({
    String? token,
    DateTime? tokenExpiresAt,
    Object? refreshToken = _Undefined,
    _i2.AppUser? userInfo,
    Object? members = _Undefined,
  }) {
    return LoginResponse(
      token: token ?? this.token,
      tokenExpiresAt: tokenExpiresAt ?? this.tokenExpiresAt,
      refreshToken: refreshToken is String? ? refreshToken : this.refreshToken,
      userInfo: userInfo ?? this.userInfo.copyWith(),
      members: members is List<_i3.Member>?
          ? members
          : this.members?.map((e0) => e0.copyWith()).toList(),
    );
  }
}
