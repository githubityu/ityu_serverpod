import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/dtos/login_response.dart';
import '../services/service_extensions.dart';

class AuthEndpoint extends Endpoint {
  /// 登录
  Future<AuthSuccess?> login(
    Session session,
    String identifier, {
    String? password,
    String? verificationCode,
  }) async {
    ;
    return await session.authMy.login(
      identifier,
      password: password,
      code: verificationCode,
    );
  }

  Future<LoginResponse?> loginApp(
    Session session,
    String identifier, {
    String? password,
    String? verificationCode,
  }) async {
    ;
    return await session.authMy.loginForApp(
      identifier,
      password: password,
      code: verificationCode,
    );
  }

  Future<AuthSuccess?> register(
    Session session,
    String? username,
    String? phoneNumber,
    String password, {
    String? fullName,
    String? email,
    String? role,
  }) async {
    return await session.authMy.register({
      'username': username,
      'phoneNumber': phoneNumber,
      'password': password,
      'fullName': fullName,
      'email': email,
      'role': role,
    });
  }

  Future<LoginResponse?> registerApp(
    Session session,
    String? username,
    String? phoneNumber,
    String password, {
    String? fullName,
    String? email,
    String? role,
  }) async {
    return await session.authMy.registerForApp({
      'username': username,
      'phoneNumber': phoneNumber,
      'password': password,
      'fullName': fullName,
      'email': email,
      'role': role,
    });
  }

  /// 注销设备
  Future<bool> signOutDevice(Session session, {String? authId}) async {
    return await session.authMy.signOutDevice(authId);
  }
}
