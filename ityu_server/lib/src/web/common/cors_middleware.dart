import 'package:serverpod/serverpod.dart';

class CorsMiddleware extends MiddlewareObject {
  @override
  Handler call(Handler next) {
    return (request) async {
      // 1. 拦截并处理 OPTIONS 预检请求 (针对浏览器的跨域安全检查)
      if (request.method == Method.options) {
        return Response.noContent(
          headers: Headers.build((h) {
            // 注意：Serverpod 新版中 Header 的值必须是一个列表 []
            h['Access-Control-Allow-Origin'] = ['*'];
            h['Access-Control-Allow-Methods'] = [
              'GET',
              'POST',
              'OPTIONS',
              'DELETE',
              'PUT',
              'PATCH',
            ];
            h['Access-Control-Allow-Headers'] = [
              'Content-Type',
              'Authorization',
              'Token',
              'X-App-Key',
              'X-Requested-With',
            ];
            h['Access-Control-Max-Age'] = ['86400']; // 24小时有效，减少预检频率
          }),
        );
      }

      // 2. 执行后续的业务逻辑（AuthMiddleware -> RpcGatewayRoute）
      final result = await next(request);

      // 3. 为正常返回的响应补上跨域头
      if (result is Response) {
        // 由于 Response 对象一旦创建通常是不可变的，
        // 我们通过提取原有的状态码和 Body 来创建一个带有新 Header 的新响应
        return Response(
          result.statusCode,
          body: result.body,
          headers: Headers.build((h) {
            // 复制该请求原本已经设置的 Header (如 Content-Type)
            h.addAll(result.headers);

            // 强制覆盖/注入跨域所需的关键头
            h['Access-Control-Allow-Origin'] = ['*'];
            h['Access-Control-Allow-Methods'] = [
              'GET',
              'POST',
              'OPTIONS',
              'DELETE',
              'PUT',
              'PATCH',
            ];
            h['Access-Control-Allow-Headers'] = [
              'Content-Type',
              'Authorization',
              'Token',
              'X-App-Key',
            ];
            // 允许前端 JS 读取的特殊 Header（如果有的话）
            h['Access-Control-Expose-Headers'] = [
              'Content-Length',
              'X-Server-Time',
            ];
          }),
        );
      }

      // 如果 result 是其他类型（如重定向），原样返回
      return result;
    };
  }
}
