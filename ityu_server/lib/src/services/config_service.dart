import 'package:ityu_server/src/services/base_service.dart';

import '../generated/protocol.dart';
import '../utils/cache_keys.dart' show CacheKey;

class ConfigService extends BaseService {
  ConfigService(super.session);

  // 获取配置
  Future<String?> get(String key) async {
    // 1. 先尝试从 Redis 获取 (性能最高)
    var cached = await session.caches.global.get(CacheKey.configKey(key)) ;
    if (cached != null) return (cached as SimpleData).data;

    // 2. 如果 Redis 没有，从数据库查
    var entry = await SystemConfig.db.findFirstRow(
      session,
      where: (t) => t.configKey.equals(key),
    );

    if (entry != null) {
      // 3. 存入缓存，下次就快了
      // 此时 wrapper 是 SerializableModel，不会报错
      await session.caches.global.put(
        CacheKey.configKey(key),
        SimpleData(data: entry.configValue),
        // 可选：设置缓存有效期，比如 1 小时
        lifetime: const Duration(hours: 1),
      );
      return entry.configValue;
    }
    return null;
  }

  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) {
    return switch (methodName) {
      'get' => get(args['key']),
      _ => throw AppException(message: '方法 [$methodName] 不支持', code: 400),
    };
  }
}
