import 'package:serverpod/server.dart';

import '../../../generated/entities/app_user.dart';
import '../../../utils/app_error.dart';
import '../../../utils/app_scopes.dart';

abstract class BaseAdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  @override
  Set<Scope> get requiredScopes => {AppScopes.admin};

  /// 获取并深度校验当前管理员对象
  /// 解决 JWT 没过期但管理员已被封禁或降权的问题
  Future<AppUser> getAuthenticatedAdmin(Session session) async {
    // 1. 获取标识 (authenticated 不是 Future)
    final authInfo = session.authenticated;
    final uuid = AppError.unauthorized.require(
      authInfo?.userIdentifier,
      msg: '身份凭证无效，请重新登录',
    );
    // 2. 从数据库查找记录
    final admin = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.uuid.equals(uuid),
    );
    // 3. 校验存在性、状态、角色
    AppError.notFound.require(admin, msg: '管理员账户不存在');
    return AppError.forbidden.check<AppUser>(
      admin!,
          (a) => a.isActive && a.role == AppScopes.admin.name, // 此时 a 会被正确识别为 AppUser
      msg: '管理员账号已禁用或权限已变更',
    );

  }
}