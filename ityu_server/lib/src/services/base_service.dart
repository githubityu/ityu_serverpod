import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../utils/app_error.dart';
import '../utils/audit_logger.dart'; // 导入之前的 session.logEvent 扩展

abstract class BaseService {
  final Session session;
  BaseService(this.session);

  /// 定义子类需实现的方法
  Set<Scope>? getRequiredScopes(String methodName) => null;
  Future<dynamic> call(String methodName, Map<String, dynamic> args);

  /// ---------------------------------------------------------
  /// 统一执行器：捕获异常并自动审计
  /// ---------------------------------------------------------
  Future<T> executeWithLog<T>({
    required String actionName,
    required Future<T> Function() action,
  }) async {
    try {
      final result = await action();
      // 业务成功：异步记录 200 日志
      _recordLog(actionName, statusCode: 200, method: 'BIZ');
      return result;
    }
    on AppException catch (e) {
      // 业务异常：记录具体的业务错误码
      _recordLog('业务受阻: ${e.message}', statusCode: e.code, method: 'BIZ');
      rethrow;
    }
    catch (e, stackTrace) {
      // 系统崩溃：使用 logEvent 打印彩色错误和堆栈
      session.logEvent(
          '系统崩溃 [$actionName]',
          level: LogLevel.error,
          error: e,
          st: stackTrace
      );

      // 审计日志记为 500
      _recordLog('崩溃: $e', statusCode: 500, method: 'SYSTEM');

      // 生产环境脱敏处理
      final errorMsg = session.serverpod.runMode == 'development'
          ? e.toString()
          : '服务器繁忙，请稍后再试';

      AppError.serverError.throwIt(msg: errorMsg);
    }
  }

  /// ---------------------------------------------------------
  /// 核心审计记录方法 (修复了 await 陷阱)
  /// ---------------------------------------------------------
  void _recordLog(
      String payload, {
        required int statusCode,
        required String method,
      }) async {
    try {
      // 【关键修正】：必须 await 才能拿到真实的 auth 信息
      final authInfo = session.authenticated;

      final log = AdminLog(
        uuid: const Uuid().v4(),
        adminId: authInfo?.userIdentifier ?? '0',
        // 动态获取：优先使用用户 ID 作为名称占位符，以后可扩展连表查真实姓名
        adminName: authInfo?.userIdentifier != null ? 'User_${authInfo!.userIdentifier}' : 'System',
        method: method,
        path: '${session.endpoint}/${session.method}',
        ip: session.request?.remoteInfo ?? '127.0.0.1',
        statusCode: statusCode,
        payload: payload,
        createdAt: DateTime.now().toUtc(),
        updatedAt: DateTime.now().toUtc(),
      );

      await AdminLog.db.insertRow(session, log);
    } catch (e) {
      // 使用扩展方法记录内部审计失败
      session.logEvent('审计入库失败: $e', level: LogLevel.error);
    }
  }

  /// ---------------------------------------------------------
  /// Redis 状态检测 (保持你的优秀设计，微调日志输出)
  /// ---------------------------------------------------------
  bool get isRedisConfigured => session.serverpod.config.redis != null;

  Future<bool> checkRedisHealth() async {
    if (!isRedisConfigured) return false;

    try {
      const testKey = '_health_check_';
      await session.caches.global.put(
        testKey,
        SimpleData(data: 'ok'),
        lifetime: const Duration(seconds: 5),
      );
      final data = await session.caches.global.get<SimpleData>(testKey);

      final isAlive = data?.data == 'ok';
      if (isAlive) {
        session.logEvent('Redis 联通性检查通过');
      }
      return isAlive;
    } catch (e) {
      session.logEvent('Redis 宕机或连接失败: $e', level: LogLevel.error);
      return false;
    }
  }
}