// lib/src/web/common/error_middleware.dart

import 'package:serverpod/serverpod.dart';
import '../../utils/audit_logger.dart';
import '../../utils/web_utils.dart';

class GlobalErrorMiddleware extends MiddlewareObject {
  @override
  Handler call(Handler next) {
    return (request) async {
      try {
        return await next(request);
      } catch (e, stackTrace) {
        // 1. 获取 Session
        final session = await request.session;

        // 2. 使用你最优雅的扩展记录日志
        // 本地环境：终端会喷出红色的错误和堆栈
        // 生产环境：记录到数据库 serverpod_log 表中，Insights 可查
        session.logEvent(
          'WebServer 崩溃拦截 | 路径: ${request.url.path}',
          level: LogLevel.error,
          error: e,
          st: stackTrace,
        );

        // 3. 构建返回给前端的消息内容
        // 策略：如果是开发环境，把具体报错带上，方便小程序前端直接看原因；
        //      如果是生产环境，返回模糊信息，保护服务器隐私。
        final String friendlyMessage = (session.serverpod.runMode == 'development')
            ? 'Server Error: ${e.toString()}'
            : '服务器繁忙，请稍后再试';

        // 4. 返回标准 JSON 格式 (500 状态码)
        return Rt.responseJson(
          body: ResponseData(
            success: false,
            data: null,
            msg: friendlyMessage,
            code: 500,
          ),
          statusCode: 500,
        );
      }
    };
  }
}