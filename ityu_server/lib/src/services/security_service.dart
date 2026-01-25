import 'dart:math';
import 'package:bcrypt/bcrypt.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';
import '../utils/app_error.dart';
import '../utils/cache_keys.dart';
import '../utils/app_scopes.dart';
import 'base_service.dart';
import 'user_manager.dart';

class SecurityService extends BaseService {
  SecurityService(super.session);

  @override
  Set<Scope>? getRequiredScopes(String methodName) {
    return switch (methodName) {
      'signOut' => {},
      _ => null,
    };
  }

  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'sendCode' => await sendCode(args['identifier']),
      'login' => await login(args['identifier'], password: args['password'], code: args['code']),
      'loginForApp' => await loginForApp(args['identifier'], password: args['password'], code: args['code']),
      'register' => await register(args),
      'registerForApp' => await registerForApp(args),
      'seedSuperAdmin' => await seedSuperAdmin(),
      'signOut' => await signOutDevice(args['authId']),
      _ => throw AppException(message: '方法不支持$methodName', code: 400),
    };
  }

  // ===========================================================================
  // 核心逻辑抽离 (私有方法)
  // ===========================================================================

  /// 统一的登录核心验证
  Future<AppUser> _authenticate(String? identifier, {String? password, String? code}) async {
    AppError.paramsError.requireNotBlank(identifier);

    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.username.equals(identifier) | t.phoneNumber.equals(identifier),
    );

    if (user == null) throw AppError.notFound.throwIt(msg: '账号或密码不正确');
    AppError.userDisabled.assertIt(user.isActive);

    bool isOk = false;
    if (code != null) {
      final cacheData = await session.caches.global.get<SimpleData>(CacheKey.smsCode(identifier!));
      isOk = (cacheData != null && cacheData.data == code);
    } else if (password != null) {
      isOk = BCrypt.checkpw(password, user.passwordHash!);
    }

    if (!isOk) throw AppError.invalidPassword.throwIt(msg: '账号或密码不正确');
    return user;
  }

  /// 统一的注册核心流程 (带事务)
  Future<AppUser> _performRegister(Map<String, dynamic> args) async {
    final username = AppError.paramsError.requireNotBlank(args['username']);
    final password = AppError.paramsError.requireNotBlank(args['password']);

    return await session.db.transaction((transaction) async {
      // 1. 创建全局用户
      final newUser = await UserManager.createFullUser(
        session,
        username: username,
        password: password,
        phoneNumber: args['phoneNumber'],
        role: AppScopes.user.name,
      );

      // 2. 绑定到默认租户
      await handleUserRegistration(session, newUser);

      return newUser;
    });
  }

  /// 构造 App 专用的登录响应
  Future<LoginResponse> _buildLoginResponse(AppUser user) async {
    final authSuccess = await issueAuthSuccess(user);

    // 获取用户所属的所有租户及其角色
    final members = await Member.db.find(
      session,
      where: (m) => m.userId.equals(user.id),
      include: Member.include(tenant: Tenant.include()),
    );

    return LoginResponse(
      token: authSuccess.token,
      tokenExpiresAt: authSuccess.tokenExpiresAt!,
      refreshToken: authSuccess.refreshToken,
      userInfo: user,
      members: members, // 多租户信息
    );
  }

  // ===========================================================================
  // 公开接口实现
  // ===========================================================================

  Future<AuthSuccess?> register(Map<String, dynamic> args) async {
    return await executeWithLog(
      actionName: 'Register: ${args['username']}',
      action: () async {
        final user = await _performRegister(args);
        return await issueAuthSuccess(user);
      },
    );
  }

  Future<LoginResponse?> registerForApp(Map<String, dynamic> args) async {
    return await executeWithLog(
      actionName: 'AppRegister: ${args['username']}',
      action: () async {
        final user = await _performRegister(args);
        return await _buildLoginResponse(user);
      },
    );
  }

  Future<AuthSuccess?> login(String? identifier, {String? password, String? code}) async {
    final user = await _authenticate(identifier, password: password, code: code);
    return await issueAuthSuccess(user);
  }

  Future<LoginResponse?> loginForApp(String? identifier, {String? password, String? code}) async {
    final user = await _authenticate(identifier, password: password, code: code);
    return await _buildLoginResponse(user);
  }

  // ===========================================================================
  // 辅助与初始化方法
  // ===========================================================================

  Future<bool> sendCode(String? identifier) async {
    AppError.paramsError.requireNotBlank(identifier);
    final cooldownKey = 'cooldown:$identifier';
    if (await session.caches.global.get<SimpleData>(cooldownKey) != null) {
      throw AppException(message: '请求太频繁', code: 429);
    }

    final code = (Random().nextInt(900000) + 100000).toString();
    await session.caches.global.put(CacheKey.smsCode(identifier!), SimpleData(data: code), lifetime: const Duration(minutes: 5));
    await session.caches.global.put(cooldownKey, SimpleData(data: '1'), lifetime: const Duration(seconds: 60));

    print('【验证码】$identifier -> $code');
    return true;
  }

  Future<AuthSuccess> issueAuthSuccess(AppUser user) async {
    final manager = AuthServices.getTokenManager<JwtTokenManager>();
    final userUuid = UuidValue.fromString(user.uuid);

    final authSuccess = await manager.issueToken(
      session,
      authUserId: userUuid,
      method: 'custom',
      scopes: AppScopes.fromRole(user.role),
    );

    await session.caches.global.put(
      CacheKey.auth(user.uuid),
      SimpleData(data: 'valid'),
      lifetime: manager.jwt.config.accessTokenLifetime,
    );
    return authSuccess;
  }

  Future<bool> signOutDevice(String? authId) async {
    final targetId = authId ?? session.authenticated?.authId;
    if (targetId == null) return false;

    final manager = AuthServices.getTokenManager<JwtTokenManager>();
    await manager.revokeToken(session, tokenId: targetId);
    await session.caches.global.invalidateKey(CacheKey.auth(targetId));
    return true;
  }

  Future<void> seedSuperAdmin() async {
    if (await AppUser.db.count(session) > 0) return;

    await session.db.transaction((transaction) async {
      final admin = await UserManager.createFullUser(
        session,
        username: 'admin',
        password: 'admin123456',
        role: AppScopes.admin.name,
      );
      // 超级管理员默认也加入第一个默认租户
      await handleUserRegistration(session, admin);
    });
  }

  Future<void> handleUserRegistration(Session session, AppUser newUser) async {
    var tenant = await Tenant.db.findFirstRow(session, where: (t) => t.code.equals('default'));
    tenant ??= await Tenant.db.insertRow(session, Tenant(name: '系统默认租户', code: 'default'));

    // 建立租户成员关系
    await Member.db.insertRow(
      session,
      Member(
        tenantId: tenant.id!,
        userId: newUser.id!,
        role: AppRole.admin,
      ),
    );
  }
}