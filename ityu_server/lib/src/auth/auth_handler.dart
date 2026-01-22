// lib/src/auth/auth_handler.dart

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';
import '../utils/cache_keys.dart';
import '../utils/audit_logger.dart'; // 导入你的 logEvent 扩展

class JwtAuthHandler {

  /// 1. 统一验证入口
  static Future<AuthenticationInfo?> verify(Session session, String token) async {
    try {
      final manager = AuthServices.getTokenManager<JwtTokenManager>();

      // A. 系统级校验：签名是否篡改、是否过期、发行者是否匹配
      // 该方法由 Serverpod 内部实现，极其安全
      final info = await manager.validateToken(session, token);

      if (info == null) return null;

      // B. 业务级校验：检查会话是否被注销或踢下线
      return await businessCheck(session, info);

    } catch (e, st) {
      session.logEvent('JWT 解析流程崩溃', level: LogLevel.error, error: e, st: st);
      return null;
    }
  }

  /// 2. 仅负责业务状态检查 (Redis 极速拦截 + 数据库备份检查)
  static Future<AuthenticationInfo?> businessCheck(Session session, AuthenticationInfo info) async {
    // 系统生成的 authId 是一定存在的
    final String authId = info.authId;

    // A. 优先从 Redis 全局缓存读取 (命中率 99%)
    final cacheKey = CacheKey.auth(authId);
    var cache = await session.caches.global.get<SimpleData>(cacheKey);

    if (cache != null) {
      return info; // 缓存中有记录，秒级放行
    }

    // B. Redis 没命中 (可能是缓存过期或 Redis 重启)，查询系统数据库表兜底
    try {
      // 将 authId 字符串转换为系统主键所需的 UuidValue
      final refreshTokenId = UuidValue.fromString(authId);

      // 直接使用你找到的系统内置 RefreshToken 仓储
      // 这个表存的是所有有效的“刷新令牌”会话
      final tokenEntry = await RefreshToken.db.findById(session, refreshTokenId);

      // 如果记录不存在，说明该 Token 已被管理员 revoke（注销）或已彻底过期
      if (tokenEntry == null) {
        session.logEvent('拦截到已注销会话: $authId', level: LogLevel.warning);
        return null;
      }

      // C. 数据库确认有效，回填 Redis 缓存
      // 有效期建议设为 60 分钟，平衡安全与性能
      await session.caches.global.put(
          cacheKey,
          SimpleData(data: 'valid'),
          lifetime: const Duration(minutes: 60)
      );

      return info;
    } catch (e) {
      // 如果 UUID 格式非法或数据库查询异常
      return null;
    }
  }
}