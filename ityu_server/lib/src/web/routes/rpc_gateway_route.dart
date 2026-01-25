// lib/src/web/routes/rpc_gateway_route.dart

import 'package:serverpod/serverpod.dart';
import '../../generated/protocol.dart';
import '../../utils/audit_logger.dart';
import '../../utils/rpc_helpers.dart';
import '../../utils/web_utils.dart';

class RpcGatewayRoute extends Route {
  // 保持对常用方法的支持
  RpcGatewayRoute() : super(methods: {Method.post, Method.get,Method.options});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    try {
      // 1. 解析路径：获取模块和方法
      final rpc = RpcParser.parsePath(session, request);

      if (rpc.service == null) {
        return Rt.failWithStatusCode(404, '模块 [${rpc.module}] 不存在或未注册');
      }

      // 2. 合并参数：支持从 Body (JSON/Multipart) 和 URL Query 中同时读取
      // 这样逻辑更强健：GET 调用的查询参数也能传给 Service
      final Map<String, dynamic> bodyArgs = await RpcParser.parseBody(request,session);
      final Map<String, dynamic> queryArgs = request.url.queryParameters;
      final Map<String, dynamic> finalArgs = {...queryArgs, ...bodyArgs};

      // 3. 执行业务逻辑
      final dynamic result = await rpc.service!.call(rpc.method, finalArgs);

      // 4. 智能包装返回：
      // 如果 Service 返回的是 ResponseData 类型 (比如 Rt.okWithTable 生成的结果)，则直接返回
      if (result is ResponseData) {
        return Rt.responseJson(body: result);
      }
      // 否则，使用通用的 Data 包装返回
      return Rt.okWithData(result);
    } on AppException catch (e) {
      // 捕获业务异常：使用对应的错误码
      return Rt.failWithStatusCode(e.code, e.message);
    } catch (e, st) {
      // 捕获代码崩溃：使用 logEvent 记录带颜色的详细堆栈
      session.logEvent(
        '网关执行崩溃 | 路径: ${request.url.path}',
        level: LogLevel.error,
        error: e,
        st: st,
      );

      // 生产环境脱敏
      final String msg = session.serverpod.runMode == 'development'
          ? '执行异常: ${e.toString()}'
          : '服务器繁忙，请稍后再试';

      return Rt.failWithStatusCode(500, msg);
    }
  }
}