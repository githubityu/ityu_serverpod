import 'dart:convert';
import 'dart:io';
import 'package:ityu_server/src/services/service_extensions.dart';
import 'package:ityu_server/src/utils/audit_logger.dart';
import 'package:serverpod/serverpod.dart';
import '../../utils/web_utils.dart'; // 假设你的 Rt 类在这里

class WechatNotifyRoute extends Route {
  WechatNotifyRoute() : super(methods: {Method.post});
  @override
  Future<Result> handleCall(Session session, Request request) async {
    // 1. 校验请求方式
    try {
      // 2. 获取原始 Body 和 Headers
      final String rawBody = await request.readAsString();

      // 注意：Serverpod 的 headers 返回的是 List<String>，需要取第一个
      final Map<String, dynamic> headers = {
        'wechatpay-timestamp': request.headers['wechatpay-timestamp']?.first,
        'wechatpay-nonce': request.headers['wechatpay-nonce']?.first,
        'wechatpay-signature': request.headers['wechatpay-signature']?.first,
      };

      // 3. 调用 Service 执行核心逻辑
      await session.wxService.processPayNotify(rawBody, headers);
      // 4. 微信支付 V3 要求成功时返回 200，且 Body 为特定的 JSON
      return Response.ok(
          body: Body.fromString(jsonEncode({'code': 'SUCCESS', 'message': '成功'}))
      );
    } catch (e, st) {
      session.logEvent(
        '微信支付回调处理崩溃',
        level: LogLevel.error,
        error: e,
      );
      // 即使失败也建议返回非 200 状态码，微信会择机重试
      return Rt.failWithStatusCode(
        HttpStatus.unauthorized,
        'sign error',
      );
    }
  }
}
