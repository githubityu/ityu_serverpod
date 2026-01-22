import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/cache_keys.dart';
import '../utils/audit_logger.dart'; // 导入你的 logEvent 扩展

class JwtRefreshEndpoint extends RefreshJwtTokensEndpoint {

  @override
  Future<AuthSuccess> refreshAccessToken(Session session, {required String refreshToken}) async {
    // 1. 调用父类逻辑执行【令牌轮转】
    // 这里会自动：校验旧令牌 -> 数据库标记失效 -> 创建新令牌对
    final AuthSuccess authSuccess = await super.refreshAccessToken(
      session,
      refreshToken: refreshToken,
    );
    // 2. 获取内置 JWT 管理器配置
    final manager = AuthServices.getTokenManager<JwtTokenManager>();
    // 3. 【核心同步】：将新签发的会话状态同步到 Redis
    // 必须做这一步，否则下一次 API 请求进入 AuthMiddleware 时会因为 Redis 没中而去查库，甚至被拦截
    await session.caches.global.put(
      CacheKey.auth(authSuccess.authUserId.toString()),
      SimpleData(data: 'valid'),
      lifetime: manager.jwt.config.accessTokenLifetime,
    );

    // 4. 使用你最优雅的日志扩展进行记录
    session.logEvent(
      'Token 自动续期成功 | SessionID: ${authSuccess.authUserId}',
      level: LogLevel.debug,
    );

    // 5. 返回结果，前端管理器会自动更新本地存储的 token 和 refreshToken
    return authSuccess;
  }
}