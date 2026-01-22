
import 'package:ityu_server/src/services/service_extensions.dart';
import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';
import 'base_admin_endpoint.dart';


class UserAdminEndpoint extends BaseAdminEndpoint {


  /// 获取列表
  Future<List<AppUser>> getAllUsers(Session session, {String? query, int limit = 20, int offset = 0}) async {
    return await session.appUser.getAll(query: query, limit: limit, offset: offset);
  }

  /// 创建
  /// 更新
  Future<AppUser?> updateUser(Session session, AppUser user, {String? newPassword}) async {
    return await session.appUser.update(user, newPassword: newPassword);
  }
  /// 禁用/启用
  Future<bool> toggleUserActive(Session session, int userId) async {
    return await session.appUser.toggleActive(userId);
  }
}