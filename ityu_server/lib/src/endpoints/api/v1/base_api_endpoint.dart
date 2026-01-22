import 'package:serverpod/server.dart';

import '../../../generated/entities/app_user.dart';
import '../../../utils/app_error.dart';

abstract class BaseApiEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  @override
  Set<Scope> get requiredScopes => {};

  /// 获取当前登录用户的业务 UUID (同步方法即可)
  String? _getUserUuid(Session session) {
    return session.authenticated?.userIdentifier;
  }

  /// 安全校验：越权检查 (防止 A 修改 B 的数据)
  Future<void> ensureOwner(Session session, String? resourceOwnerUuid) async {
    final currentUserUuid = _getUserUuid(session);
    if (currentUserUuid == null || currentUserUuid != resourceOwnerUuid) {
      AppError.forbidden.throwIt(msg: '你没有权限操作此资源');
    }
  }

  /// 获取当前活跃的 AppUser 完整对象 (含禁用拦截)
  Future<AppUser> getAuthenticatedUser(Session session) async {
    // 1. 获取标识
    final uuid = AppError.unauthorized.require(
      _getUserUuid(session),
      msg: '身份凭证失效',
    );

    // 2. 查库
    final userRow = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.uuid.equals(uuid),
    );

    // 3. 校验并利用返回值（自动晋升为非空 AppUser）
    final user = AppError.notFound.require(userRow, msg: '账户不存在');

    // 4. 状态检查
    AppError.userDisabled.assertIt(user.isActive);

    return user;
  }
}