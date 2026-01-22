
import 'package:serverpod/serverpod.dart';
// 建议统一引入 protocol.dart，它包含了所有生成的模型类
import '../../../generated/protocol.dart';
import '../../../services/service_extensions.dart';
import '../../../utils/audit_logger.dart';
import 'base_admin_endpoint.dart';

class ApiKeyEndpoint extends BaseAdminEndpoint {
  // 核心：仅限管理员访问
  @override
  bool get requireLogin => true;

  @override
  Set<Scope> get requiredScopes => {};

  /// 获取列表
  Future<List<ApiKey>> getAll(Session session) async {
    // 实例化 Service 并传入当前 session，然后调用实例方法
    return await session.apiKey.listAll();
  }

  /// 创建 Key
  Future<ApiKey> createKey(Session session, String clientName, {String? customKey}) async {
    return await session.apiKey.create(
      clientName: clientName,
      keyValue: customKey,
    );
  }

  /// 删除 Key
  Future<void> deleteKey(Session session, String uuid) async {
    final admin = await getAuthenticatedAdmin(session);
    session.logEvent('管理员 ${admin.username} 正在执行删除操作');
    await session.apiKey.delete(uuid);
  }

  /// 切换状态
  Future<bool> toggleKeyStatus(Session session, String uuid) async {
    return await session.apiKey.toggleStatus(uuid);
  }
}