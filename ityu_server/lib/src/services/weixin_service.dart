import 'dart:convert';

import 'package:ityu_server/src/utils/audit_logger.dart';

import '../generated/exceptions/app_exception.dart';
import '../utils/wx_utils.dart';
import 'base_service.dart';
import 'config_service.dart';

class WeiXinService extends BaseService {
  WeiXinService(super.session);

  /// 统一获取配置映射
  Future<Map<String, String>> _getConfig() async {
    final config = ConfigService(session);
    return {
      'appId': await config.get('wx_app_id') ?? '',
      'mchId': await config.get('wx_mch_id') ?? '',
      'mchSerialNo': await config.get('wx_cert_serial') ?? '',
      'apiV3Key': await config.get('wx_v3_key') ?? '',
      'appSecret': await config.get('wx_app_secret') ?? '',
      'privateKey': await config.get('apiclient_key') ?? '',
      'notifyUrl': await config.get('pay_notify_url') ?? '',
      'pubKey': await config.get('pub_key') ?? '',
    };
  }

  /// 核心业务：获取小程序支付参数
  Future<Map<String, String>> getJsapiParams(Map<String, dynamic> args) async {
    final c = await _getConfig();

    // 1. 换取 OpenID
    final code = args['code']?.toString();
    if (code == null || code.length < 10) throw AppException(message: '无效的 Code', code: 400);

    final authData = await WxUtils.fetchOpenId(code: code, appId: c['appId']!, appSecret: c['appSecret']!);
    final openid = authData['openid'];
    if (openid == null) throw AppException(message: '获取 OpenID 失败', code: 400);

    // 2. 统一下单获取 prepay_id
    final prepayId = await WxUtils.requestJsapiPrepay(
      openid: openid,
      description: args['description'] ?? '购买商品',
      amountInCents: int.tryParse(args['amountInCents']?.toString() ?? '1') ?? 1,
      config: c,
    );

    if (prepayId == null) throw AppException(message: '微信下单失败', code: 400);

    // 3. 生成二次签名返回
    return WxUtils.generatePayParams(
      appId: c['appId']!,
      prepayId: prepayId,
      privateKey: c['privateKey']!,
    );
  }

  /// 回调解密接口
  Future<String> decryptV3Notify(Map<String, dynamic> args) async {
    final c = await _getConfig();
    return WxUtils.decryptV3Notify(
      apiV3Key: c['apiV3Key']!,
      nonce: args['nonce'],
      associatedData: args['associatedData'],
      ciphertext: args['ciphertext'],
    );
  }

  Future<dynamic> decryptPhoneNumber(Map<String, dynamic> args) async {
    final decryptedString = WxUtils.decryptPhoneNumber(
      sessionKey: args['sessionKey'],
      iv: args['iv'],
      encryptedData: args['encryptedData'],
    );

    try {
      return jsonDecode(decryptedString);
    } catch (e) {
      // 如果解析 JSON 失败，至少返回原字符串
      return decryptedString;
    }
  }

  Future<Map<String, dynamic>> processPayNotify(String rawBody, Map<String, dynamic> headers) async {
    final c = await _getConfig();
    final debugData ={
      ...headers,
      'body': rawBody,
    };
    print('--- 微信回调调试数据开始 ---');
    print(jsonEncode(debugData));
    print('--- 微信回调调试数据结束 ---');
    // 1. 验证签名 (确保是微信发的)
     WxUtils.verifyNotifySignature(
      body: rawBody,
      headers: headers,
      platformPublicKey: c['pubKey']!,
    );
    // 2. 解密 resource 字段
    final bodyJson = jsonDecode(rawBody);
    final resource = bodyJson['resource'];

    final decryptedStr = WxUtils.decryptV3Notify(
      apiV3Key: c['apiV3Key']!,
      nonce: resource['nonce'],
      associatedData: resource['associated_data'],
      ciphertext: resource['ciphertext'],
    );

    final result = jsonDecode(decryptedStr);

    // 3. 提取核心字段
    final String outTradeNo = result['out_trade_no']; // 商户订单号
    final String transactionId = result['transaction_id']; // 微信流水号
    final String tradeState = result['trade_state']; // 支付状态
    session.logEvent('微信支付回调解析成功: 订单号=$outTradeNo, 状态=$tradeState');
    // 4. 执行业务逻辑 (例如更新数据库中的订单状态)
    if (tradeState == 'SUCCESS') {
      await _handleOrderSuccess(outTradeNo, transactionId);
    }
    return result;
  }
  Future<void> _handleOrderSuccess(String outTradeNo, String transactionId) async {
    // 这里写你的数据库操作
    // var order = await Order.db.findFirstRow(session, where: (t) => t.orderNo.equals(outTradeNo));
    // ... 更新状态为已支付
  }
  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'getJsapiParams' => getJsapiParams(args),
      'decryptPhoneNumber' => decryptPhoneNumber(args),
      'decryptV3Notify' => decryptV3Notify(args),
      _ => throw AppException(message: '方法 [$methodName] 不支持', code: 400),
    };
  }
}