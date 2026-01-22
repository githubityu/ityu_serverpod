// lib/src/web/router.dart

import 'dart:io';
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

    // 1. 获取配置
    final rateLimit = int.tryParse(pod.getPassword('httpRateLimit') ?? '60') ?? 60;

    // --- 【第一层：全局防护 (针对全站端口所有路径)】 ---
    ws
      ..addMiddleware(GlobalErrorMiddleware().call, '/') // 最外层：捕获一切逻辑崩溃
      ..addMiddleware(CorsMiddleware().call, '/');        // 处理跨域 (必须在 Auth 之前)

    // --- 【第二层：静态资源与基础页面注册】 ---
    ws
      ..addRoute(RootRoute(), '/')
      ..addRoute(RootRoute(), '/index.html')
      ..addRoute(StaticRoute.directory(Directory('web/static')), '/');

    // 自动配置接口 (供 Flutter Web 启动时嗅探后端地址)
    ws.addRoute(
      AppConfigRoute(apiConfig: pod.config.apiServer),
      '/app/assets/assets/config.json',
    );

    // --- 【第三层：托管 Flutter 管理后台网页】 ---
    _registerFlutterApp(pod);

    // --- 【第四层：API 核心防护 (仅针对网关接口)】 ---
    ws
      ..addMiddleware(AuthMiddleware().call, ApiConfig.apiRoot)        // 身份安检
      ..addMiddleware(RateLimitMiddleware(limit: rateLimit).call, ApiConfig.apiRoot); // 流量控制
    // --- 【第五层：最终业务路由】 ---
    ws.addRoute(RpcGatewayRoute(), ApiConfig.apiWildcard);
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