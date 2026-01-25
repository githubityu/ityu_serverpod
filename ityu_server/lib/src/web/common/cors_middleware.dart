import 'package:serverpod/serverpod.dart';

class CorsMiddleware extends MiddlewareObject {
  @override
  Handler call(Handler next) {
    return (request) async {
      final corsHeaders = {
        'Access-Control-Allow-Origin': ['*'],
        'Access-Control-Allow-Methods': ['GET', 'POST', 'OPTIONS', 'DELETE', 'PUT', 'PATCH'],
        'Access-Control-Allow-Headers': [
          'Content-Type',
          'Authorization',
          'Token',
          'X-App-Key',
          'X-Requested-With',
          'Accept',
          'Origin',
          'X-Server-Time',
        ],
        'Access-Control-Expose-Headers': ['Content-Length', 'X-Server-Time'],
        'Access-Control-Max-Age': ['86400'],
      };
      // 1. 处理 OPTIONS 预检请求
      if (request.method == Method.options) {
        return Response.noContent(
          headers: Headers.build((h) {
            corsHeaders.forEach((key, value) {
              h[key] = value;
            });
          }),
        );
      }
      // 2. 执行后续逻辑（AuthMiddleware -> 业务路由）
      Response response;
      try {
        final result = await next(request);

        if (result is Response) {
          response = result;
        } else {
          // 如果结果不是 Response 类型（例如重定向），则直接返回
          return result;
        }
      } catch (e) {
        // 捕获崩溃，补上跨域头返回 500，否则浏览器会显示 CORS 错误掩盖真实报错
        return Response.internalServerError(
          body: Body.fromString('Internal Server Error: $e'),
          headers: Headers.build((h) {
            corsHeaders.forEach((key, value) => h[key] = value);
          }),
        );
      }

      // 3. 为正常响应注入头部
      // 注意：Response 是不可变的，必须创建一个新实例
      return Response(
        response.statusCode,
        body: response.body,
        headers: Headers.build((h) {
          // 复制原有的 Header
          h.addAll(response.headers);
          // 强制覆盖/注入跨域头
          corsHeaders.forEach((k, v) => h[k] = v);
        }),
      );
    };
  }
}