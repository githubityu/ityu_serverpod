import 'package:serverpod/serverpod.dart';
import '../utils/app_scopes.dart';
import 'base_service.dart';
import '../generated/protocol.dart';
import '../utils/app_error.dart'; // 导入你的错误处理扩展

class ApiKeyService extends BaseService {
  ApiKeyService(super.session);

  @override
  Set<Scope>? getRequiredScopes(String methodName) {
    return switch (methodName) {
      'listAll' => {AppScopes.admin},      // 管理端通常列表也需要 admin
      'create' || 'delete' || 'toggleStatus' => {AppScopes.admin},
      _ => null,
    };
  }

  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    // 提取通用参数并转化为 String，统一处理 null
    final uuid = args['uuid']?.toString() ?? '';

    return switch (methodName) {
      'listAll' => await listAll(),
      'create' => await create(
        clientName: args['clientName']?.toString() ?? '',
        keyValue: args['keyValue']?.toString(),
      ),
      'delete' => await delete(uuid),
      'toggleStatus' => await toggleStatus(uuid),
      _ => throw AppException(message: '方法 [$methodName] 不存在', code: 400),
    };
  }

  /// 1. 获取列表
  Future<List<ApiKey>> listAll() async {
    return await ApiKey.db.find(
      session,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  /// 2. 创建 Key (增加了唯一性预校验)
  Future<ApiKey> create({required String clientName, String? keyValue}) async {
    // 使用 AppError 扩展进行非空校验
    AppError.paramsError.requireNotBlank(clientName, msg: '客户端名称不能为空');

    return await executeWithLog(
      actionName: '创建 API Key: [$clientName]',
      action: () async {
        final finalKeyValue = keyValue ?? 'ak-${const Uuid().v4().replaceAll('-', '')}';

        // 预校验：防止 keyValue 重复导致数据库抛出硬异常
        final existing = await ApiKey.db.findFirstRow(
            session,
            where: (t) => t.keyValue.equals(finalKeyValue)
        );
        AppError.paramsError.assertIt(existing == null, msg: '该 Key 值已被占用');

        final newKey = ApiKey(
          uuid: const Uuid().v4(),
          keyValue: finalKeyValue,
          clientName: clientName.trim(),
          isActive: true,
          createdAt: DateTime.now().toUtc(),
          updatedAt: DateTime.now().toUtc(),
        );

        return await ApiKey.db.insertRow(session, newKey);
      },
    );
  }

  /// 3. 删除 Key (抽取私有方法简化逻辑)
  Future<void> delete(String uuid) async {
    final key = await _findOrThrow(uuid);

    await executeWithLog(
      actionName: '删除 API Key: [${key.clientName}]',
      action: () => ApiKey.db.deleteRow(session, key),
    );
  }

  /// 4. 切换状态
  Future<bool> toggleStatus(String uuid) async {
    final key = await _findOrThrow(uuid);

    return await executeWithLog(
      actionName: '${key.isActive ? "禁用" : "启用"} API Key: [${key.clientName}]',
      action: () async {
        key.isActive = !key.isActive;
        key.updatedAt = DateTime.now().toUtc();
        await ApiKey.db.updateRow(session, key);
        return key.isActive;
      },
    );
  }

  /// ---------------------------------------------------------
  /// 内部助手方法：减少重复的查询和判空代码
  /// ---------------------------------------------------------
  Future<ApiKey> _findOrThrow(String uuid) async {
    AppError.paramsError.requireNotBlank(uuid, msg: '缺少必要标识 UUID');

    final key = await ApiKey.db.findFirstRow(
      session,
      where: (t) => t.uuid.equals(uuid),
    );

    // 使用 AppError 统一抛出 404
    return AppError.notFound.require(key, msg: '该 API Key 记录不存在');
  }
}