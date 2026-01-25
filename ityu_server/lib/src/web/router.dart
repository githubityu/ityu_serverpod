// lib/src/web/router.dart

import 'dart:io';
import 'package:ityu_server/src/web/routes/wechat_notify_route.dart';
import 'package:serverpod/serverpod.dart';
import '../utils/constants.dart';
import 'common/auth_middleware.dart';
import 'common/cors_middleware.dart';
import 'common/error_middleware.dart';
import 'common/rate_limit_middleware.dart';
import 'routes/root.dart';
import 'routes/app_config_route.dart';
import 'routes/rpc_gateway_route.dart';

class WebRouter {
  static void register(Serverpod pod) {
    final ws = pod.webServer;
    // --- 【必须放在最前面：CORS 是一切的基础】 ---
    // 无论是 OPTIONS 请求还是普通的 API 请求，都要先经过 CORS 处理
    ws.addMiddleware(CorsMiddleware().call, ApiConfig.global);

    // --- 【第二层：全局错误捕获】 ---
    ws.addMiddleware(GlobalErrorMiddleware().call, ApiConfig.global);

    // --- 【第三层：静态资源与基础页面】 ---
    ws.addRoute(RootRoute(), '/');
    ws.addRoute(RootRoute(), '/index.html');
    ws.addRoute(StaticRoute.directory(Directory('web/static')), '/');
    ws.addRoute(AppConfigRoute(apiConfig: pod.config.apiServer), '/app/assets/assets/config.json');

    // --- 【第四层：API 权限认证】 ---
    // 此时 CorsMiddleware 已经处理了 OPTIONS，AuthMiddleware 只会处理实际的 GET/POST
    final rateLimit = int.tryParse(pod.getPassword('httpRateLimit') ?? '60') ?? 60;
    ws.addMiddleware(AuthMiddleware().call, ApiConfig.apiRoot);
    ws.addMiddleware(RateLimitMiddleware(limit: rateLimit).call, ApiConfig.apiRoot);

    // --- 【第五层：业务路由】 ---
    _registerFlutterApp(pod);
    ws.addRoute(RpcGatewayRoute(), ApiConfig.apiWildcard);
    ws.addRoute(WechatNotifyRoute(), '${ApiConfig.apiRoot}/wxpay/notify');
  }

  /// 内部方法：托管已生成的 Flutter Web App
  static void _registerFlutterApp(Serverpod pod) {
    final appDir = Directory('web/app');

    if (appDir.existsSync()) {
      // 生产环境：正常托管编译后的文件
      pod.webServer.addRoute(FlutterRoute(appDir), '/app');
    } else {
      // 开发环境：如果还没构建过 Flutter Web，显示一个友好的提示页面
      final buildPage = File('web/pages/build_flutter_app.html');
      pod.webServer.addRoute(StaticRoute.file(buildPage), '/app/**');
    }
  }
}