import 'package:serverpod/serverpod.dart';
import '../../generated/protocol.dart';
import '../../utils/app_scopes.dart';
import '../../utils/audit_logger.dart'; // 导入 session.logEvent 扩展
import '../../utils/cache_keys.dart';
import '../../utils/web_utils.dart';

/// 高性能限流中间件 (基于 Redis)
class RateLimitMiddleware extends MiddlewareObject {
  final int limit;       // 允许的最大次数
  final Duration window;  // 时间窗口 (例如 1 分钟)

  RateLimitMiddleware({
    required this.limit,
    this.window = const Duration(minutes: 1),
  });

  @override
  Handler call(Handler next) {
    return (request) async {
      final session = await request.session;
      final ip = request.remoteInfo; // 获取真实客户端 IP

      // --- 1. 权限豁免逻辑 (白名单) ---
      bool isExempt = false;
      try {
        // 核心：异步检查当前请求是否携带了管理员 JWT
        final authInfo = session.authenticated;

        if (authInfo != null && authInfo.scopes.contains(AppScopes.admin)) {
          isExempt = true; // 管理员豁免
        }

        if (ip == '127.0.0.1' || ip == '::1') {
          isExempt = true; // 本地回环地址豁免
        }
      } catch (e) {
        // 如果鉴权过程发生异常（如 Token 格式错误），
        // 我们不做任何处理。isExempt 保持为 false。
        // 该请求将被视为“普通匿名用户”继续往下走限流逻辑。
        session.log('RateLimitMiddleware 身份校验静默失败: $e', level: LogLevel.debug);
      }

      // 如果符合豁免条件，直接放行，不占名额，也不查 Redis
      if (isExempt) {
        return await next(request);
      }

      // --- 2. Redis 计数逻辑 ---
      final cacheKey = CacheKey.rateLimit(ip);

      try {
        // 从 Redis (Global Cache) 获取当前 IP 的访问计数
        final cacheData = await session.caches.global.get<SimpleData>(cacheKey);
        final int currentCount = int.tryParse(cacheData?.data ?? '0') ?? 0;

        // 检查是否达到阈值
        if (currentCount >= limit) {
          session.logEvent(
            'IP $ip 触发限流限制 (当前: $currentCount, 阈值: $limit)',
            level: LogLevel.warning,
          );

          // 返回标准 429 JSON 响应
          return Rt.responseJson(
            body: ResponseData(
              success: false,
              data: null,
              msg: '请求太频繁，请稍后再试',
              code: 429,
            ),
            statusCode: 429,
          );
        }

        // --- 3. 计数器累加 ---
        // 存入 Redis，并设置过期时间。
        await session.caches.global.put(
          cacheKey,
          SimpleData(data: (currentCount + 1).toString()),
          lifetime: window,
        );

        // 验证通过，进入下一个中间件或路由逻辑
        return await next(request);

      } catch (e, st) {
        // --- 4. 故障退避 (Fail-open) ---
        // 如果 Redis 网络抖动或崩溃，记录错误日志，
        // 但必须放行用户请求，确保核心业务（如购买、登录）不中断。
        session.logEvent(
          '限流模块缓存读取异常，已自动切换为全放行模式',
          level: LogLevel.error,
          error: e,
          st: st,
        );
        return await next(request);
      }
    };
  }
}