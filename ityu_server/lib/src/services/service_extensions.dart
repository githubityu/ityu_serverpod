import 'package:ityu_server/src/services/tool_service.dart';
import 'package:ityu_server/src/services/weixin_service.dart';
import 'package:serverpod/serverpod.dart';
import 'admin_log_service.dart';
import 'api_key_service.dart';
import 'security_service.dart';
import 'base_service.dart';
import 'file_service.dart';
import 'order_service.dart';
import 'app_user_service.dart';
import 'hello_service.dart';

// 1. 定义私有的 Expando 储物柜
// 它以 Session 对象为 Key，存储一个存放 Service 实例的 Map
final _serviceCache = Expando<Map<String, dynamic>>();

extension SessionServiceExtension on Session {
  // 内部辅助方法：获取或创建属于当前 Session 的缓存池
  Map<String, dynamic> get _cache {
    var cache = _serviceCache[this];
    if (cache == null) {
      cache = <String, dynamic>{};
      _serviceCache[this] = cache;
    }
    return cache;
  }

  // 2. 改造后的 Getters：增加缓存逻辑
  // 使用 ??= 运算符：如果缓存里没有，就 new 一个并存入，然后返回
  ApiKeyService get apiKey => _cache['apiKey'] ??= ApiKeyService(this);

  HelloService get hello => _cache['hello'] ??= HelloService(this);
  ToolService get tool => _cache['tool'] ??= ToolService(this);
  WeiXinService get wxService => _cache['wxService'] ??= WeiXinService(this);

  FileService get file => _cache['file'] ??= FileService(this);

  SecurityService get authMy => _cache['authMy'] ??= SecurityService(this);

  AppUserService get appUser => _cache['appUser'] ??= AppUserService(this);

  OrderService get order => _cache['order'] ??= OrderService(this);
  AdminLogService get adminLog => _cache['adminLog'] ??= AdminLogService(this);

  // 3. 通用分发器
  // 由于上面的 getters 已经处理了缓存，这里的 switch 调用会自动享受到单例效果
  BaseService? getService(String moduleName) {
    return switch (moduleName) {
      'apiKey' => apiKey,
      'hello' => hello,
      'file' => file,
      'tool' => tool,
      'authMy' => authMy,
      'appUser' => appUser,
      'order' => order,
      'wxService' => wxService,
      'adminLog' => adminLog,
      _ => null,
    };
  }
}
