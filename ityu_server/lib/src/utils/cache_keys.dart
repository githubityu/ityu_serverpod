/// 全局缓存键管理类 (Redis 命名空间)
class CacheKey {

  /// 用户在线状态 (JWT 校验)
  /// 格式: auth:<authId>
  static String auth(String authId) => 'auth:$authId';

  /// IP 限流计数
  /// 格式: ratelimit:<ip>
  static String rateLimit(String ip) => 'ratelimit:$ip';

  /// 短信/手机验证码
  /// 格式: smscode:<phoneNumber>
  static String smsCode(String phoneNumber) => 'smscode:$phoneNumber';

  /// 以后可以增加其他业务 Key，例如：
  /// 商品详情缓存: product:detail:123
  static String productDetail(int id) => 'product:detail:$id';
  static String configKey(String key) => 'config:$key';
}
