import 'package:serverpod/server.dart';

import '../../../generated/entities/app_user.dart';
import '../../../services/service_extensions.dart';
import 'base_api_endpoint.dart';

class AccountEndpoint extends BaseApiEndpoint {

  /// 获取个人资料
  Future<AppUser> getMyProfile(Session session) async {
    return await getAuthenticatedUser(session);
  }

  /// 更新个人资料（示例）
  Future<AppUser> updateMyBio(Session session, String bio) async {
    // 1. 获取当前用户（已自动校验 isActive）
    final user = await getAuthenticatedUser(session);

    // 2. 修改允许变动的字段
    user.fullName = bio;
    // 3. 更新并返回
    return await session.appUser.update(user);
  }
}