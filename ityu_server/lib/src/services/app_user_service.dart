import 'package:bcrypt/bcrypt.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';
import '../utils/app_error.dart';
import '../utils/app_scopes.dart';
import '../utils/cache_keys.dart';
import 'base_service.dart';
import 'user_manager.dart';

class AppUserService extends BaseService {
  AppUserService(super.session);

  @override
  Set<Scope>? getRequiredScopes(String methodName) => {AppScopes.admin};

  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'getAll' => await getAll(query: args['query'], limit: args['limit'], offset: args['offset']),
      'toggleActive' => await toggleActive(args['userId']),
      'changeRole' => await changeRole(args['uuid'], args['newRole']),
      _ => throw AppException(message: '方法不支持', code: 400),
    };
  }

  /// 获取列表
  Future<List<AppUser>> getAll({String? query, int? limit, int? offset}) async {
    return await AppUser.db.find(
      session,
      where: query != null ? (t) => t.username.ilike('%$query%') | t.phoneNumber.ilike('%$query%') : null,
      limit: limit ?? 20,
      offset: offset ?? 0,
      orderDescending: true,
    );
  }

  /// 修改角色
  Future<bool> changeRole(String uuid, String newRole) async {
    await UserManager.updateRole(session, uuid, newRole);
    return true;
  }

  /// 禁用并下线
  Future<bool> toggleActive(int userId) async {
    return await executeWithLog(
      actionName: 'ToggleActive',
      action: () async {
        var user = await AppUser.db.findById(session, userId);
        if (user == null) return false;

        user.isActive = !user.isActive;
        await AppUser.db.updateRow(session, user);

        if (!user.isActive) {
          // 这里的注销逻辑是必要的，不能删
          final manager = AuthServices.getTokenManager<JwtTokenManager>();
          await manager.revokeAllTokens(session, authUserId: UuidValue.fromString(user.uuid));
          await session.caches.global.invalidateKey(CacheKey.auth(user.uuid));
        }
        return user.isActive;
      },
    );
  }

  Future<AppUser> update(AppUser inputUser, {String? newPassword}) async {
    // 1. 第一步：基本输入校验 (Fail Fast)
    // 利用 requireNotBlank 确保 uuid 存在，否则直接抛出 400
    final uuid = AppError.paramsError.requireNotBlank(
      inputUser.uuid,
      msg: '用户唯一标识不能为空',
    );

    // 2. 第二步：进入业务逻辑监控流
    return await executeWithLog(
      actionName: 'UpdateUser: $uuid',
      action: () async {
        // A. 获取数据库原始记录
        final existingRow = await AppUser.db.findFirstRow(
          session,
          where: (t) => t.uuid.equals(uuid),
        );

        // B. 校验用户是否存在 (利用 require 自动处理空检查)
        final existing = AppError.notFound.require(existingRow, msg: '找不到指定用户');

        // C. 权限校验
        final authInfo = await session.authenticated;
        final isAdmin = authInfo?.scopes.contains(AppScopes.admin) ?? false;
        final isOwner = authInfo?.userIdentifier == uuid;

        // 利用 assertIt 检查权限，如果不满足则抛出 403
        AppError.forbidden.assertIt(
          isAdmin || isOwner,
          msg: '你无权修改此用户信息',
        );

        // D. 唯一性校验：如果修改了用户名
        if (inputUser.username != null && inputUser.username != existing.username) {
          final conflict = await AppUser.db.findFirstRow(
            session,
            where: (t) => t.username.equals(inputUser.username!),
          );
          // 如果 conflict 不为 null，则抛出 400
          AppError.paramsError.assertIt(conflict == null, msg: '用户名已被占用');
          existing.username = inputUser.username;
        }

        // E. 唯一性校验：如果修改了手机号
        if (inputUser.phoneNumber != null && inputUser.phoneNumber != existing.phoneNumber) {
          final conflict = await AppUser.db.findFirstRow(
            session,
            where: (t) => t.phoneNumber.equals(inputUser.phoneNumber!),
          );
          AppError.paramsError.assertIt(conflict == null, msg: '手机号已被占用');
          existing.phoneNumber = inputUser.phoneNumber;
        }

        // F. 映射允许修改的普通字段
        existing.fullName = inputUser.fullName ?? existing.fullName;
        existing.email = inputUser.email ?? existing.email;
        // 注意：不在这里修改 role，保持职责单一，修改 role 走专门的 changeRole 方法

        // G. 处理密码修改
        if (newPassword != null && newPassword.trim().isNotEmpty) {
          existing.passwordHash = BCrypt.hashpw(newPassword, BCrypt.gensalt());
        }

        existing.updatedAt = DateTime.now().toUtc();

        // 3. 执行更新
        return await AppUser.db.updateRow(session, existing);
      },
    );
  }
}