// lib/src/web/common/auth_middleware.dart

import 'package:serverpod/serverpod.dart';
// 如果报错找不到 unwrapAuthHeaderValue，通常需要导入下面这个包
import '../../auth/auth_handler.dart';
import '../../utils/rpc_helpers.dart';
import '../../utils/web_utils.dart';

class AuthMiddleware extends MiddlewareObject {
  @override
  Handler call(Handler next) {
    return (request) async {
      final session = await request.session;
      final rpc = RpcParser.parsePath(session, request);

      if (rpc.service != null) {
        final requiredScopes = rpc.service!.getRequiredScopes(rpc.method);

        if (requiredScopes != null) {
          // 1. 获取原始 Header 字符串
          // 使用 Relic 扩展方法，true 表示执行格式校验
          String? rawHeader;
          try {
            rawHeader = request.getAuthorizationHeaderValue(true);
          } catch (e) {
            return Rt.failWithStatusCode(401, '身份认证请求头格式非法');
          }

          if (rawHeader == null) {
            return Rt.failWithStatusCode(401, '当前操作需要登录，未检测到认证凭证');
          }

          // 2. 【核心优化】：使用官方 unwrapAuthHeaderValue 进行解包
          // 它会自动识别 'Bearer ' 前缀并剥离，返回纯净的 Token
          // 如果 Header 是 'Basic ' 格式，它还会自动执行 Base64 解码
          final String? token = unwrapAuthHeaderValue(rawHeader);

          if (token == null || token.isEmpty) {
            return Rt.failWithStatusCode(401, '认证凭证内容为空');
          }

          // 3. 调用全局校验器 (系统校验 + Redis状态校验)
          final authInfo = await JwtAuthHandler.verify(session, token);

          if (authInfo == null) {
            return Rt.failWithStatusCode(401, '登录凭证已失效或已在其他设备登录');
          }

          // 4. Scope 权限校验
          if (requiredScopes.isNotEmpty) {
            if (!authInfo.scopes.containsAll(requiredScopes)) {
              return Rt.failWithStatusCode(403, '您的权限不足，无法执行此操作');
            }
          }
          // 5. 注入身份到 Session
          session.updateAuthenticated(authInfo);
        }
      }
      return await next(request);
    };
  }
}