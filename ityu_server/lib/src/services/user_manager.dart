import 'package:bcrypt/bcrypt.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';
import '../utils/app_scopes.dart';

class UserManager {
  /// 创建完整用户：同步写入 AppUser 和 AuthUser
  static Future<AppUser> createFullUser(
      Session session, {
        required String username,
        required String password,
        String? phoneNumber,
        String? role,
      }) async {
    // 1. 将唯一性检查移入此处，确保任何入口创建的用户都不会冲突
    final existing = await AppUser.db.findFirstRow(session,
        where: (t) => t.username.equals(username) | (phoneNumber != null ? t.phoneNumber.equals(phoneNumber) : Constant.bool(false))
    );
    if (existing != null) throw AppException(message: '用户名或手机号已存在', code: 400);

    return await session.db.transaction((transaction) async {
      final now = DateTime.now().toUtc();
      final uuid = const Uuid().v4();
      final scopeNames = AppScopes.namesFromRole(role);

      final appUser = AppUser(
        uuid: uuid,
        username: username,
        phoneNumber: phoneNumber,
        passwordHash: BCrypt.hashpw(password, BCrypt.gensalt()),
        role: scopeNames.first, // 自动对齐角色名
        isActive: true,
        createdAt: now,
        updatedAt: now,
      );
      var savedUser = await AppUser.db.insertRow(session, appUser, transaction: transaction);
      await AuthUser.db.insertRow(
        session,
        AuthUser(id: UuidValue.fromString(uuid), scopeNames: scopeNames, createdAt: now),
        transaction: transaction,
      );
      return savedUser;
    });
  }

  /// 同步更新角色和权限集
  static Future<void> updateRole(Session session, String uuid, String newRole) async {
    await session.db.transaction((transaction) async {
      // 更新 AppUser
      final user = await AppUser.db.findFirstRow(
          session,
          where: (t) => t.uuid.equals(uuid),
          transaction: transaction
      );
      if (user == null) throw Exception('用户不存在');

      user.role = newRole;
      user.updatedAt = DateTime.now().toUtc();
      await AppUser.db.updateRow(session, user, transaction: transaction);

      // 更新 AuthUser
      final authId = UuidValue.fromString(uuid);
      var auth = await AuthUser.db.findById(session, authId);
      final targetScopes = AppScopes.namesFromRole(newRole);

      if (auth == null) {
        await AuthUser.db.insertRow(
            session,
            AuthUser(id: authId, scopeNames: targetScopes, createdAt: DateTime.now().toUtc()),
            transaction: transaction
        );
      } else {
        auth.scopeNames = targetScopes;
        await AuthUser.db.updateRow(session, auth, transaction: transaction);
      }
    });
  }
}