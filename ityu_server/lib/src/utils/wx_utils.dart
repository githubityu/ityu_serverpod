import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'package:crypton/crypton.dart' as crypton;
import 'package:encrypt/encrypt.dart' as enc;
import 'package:pointycastle/api.dart' show AEADParameters, KeyParameter;
import 'package:pointycastle/block/aes.dart';
import 'package:pointycastle/block/modes/gcm.dart';

import '../generated/exceptions/app_exception.dart';

class WxUtils {
  static const String _v3BaseUrl = 'https://api.mch.weixin.qq.com';

  /// 1. 获取小程序 OpenID
  static Future<Map<String, dynamic>> fetchOpenId({
    required String code,
    required String appId,
    required String appSecret,
  }) async {
    final url = 'https://api.weixin.qq.com/sns/jscode2session?appid=$appId&secret=$appSecret&js_code=$code&grant_type=authorization_code';
    final response = await http.get(Uri.parse(url));
    return jsonDecode(response.body);
  }

  /// 2. 发起微信支付 V3 统一下单 (JSAPI)
  static Future<String?> requestJsapiPrepay({
    required String openid,
    required String description,
    required int amountInCents,
    required Map<String, String> config,
  }) async {
    const path = '/v3/pay/transactions/jsapi';
    final outTradeNo = const Uuid().v4().replaceAll('-', '');

    final bodyMap = {
      'appid': config['appId'],
      'mchid': config['mchId'],
      'description': description,
      'out_trade_no': outTradeNo,
      'notify_url': config['notifyUrl'],
      'amount': {'total': amountInCents, 'currency': 'CNY'},
      'payer': {'openid': openid},
    };

    final body = jsonEncode(bodyMap);
    final authHeader = generateV3Header(method: 'POST', url: path, body: body, config: config);

    final response = await http.post(
      Uri.parse('$_v3BaseUrl$path'),
      headers: {
        'Authorization': authHeader,
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Wechatpay-Serial': config['mchSerialNo']!,
      },
      body: body,
    );

    final resData = jsonDecode(response.body);
    return resData['prepay_id']?.toString();
  }

  /// 3. 生成二次签名 (返回给小程序调起支付)
  static Map<String, String> generatePayParams({
    required String appId,
    required String prepayId,
    required String privateKey,
  }) {
    final timeStamp = (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString();
    final nonceStr = const Uuid().v4().replaceAll('-', '');
    final package = 'prepay_id=$prepayId';
    final payMessage = '$appId\n$timeStamp\n$nonceStr\n$package\n';

    final rsaKey = crypton.RSAPrivateKey.fromPEM(privateKey);
    final sign = base64Encode(rsaKey.createSHA256Signature(utf8.encode(payMessage)));

    return {
      'appId': appId,
      'timeStamp': timeStamp,
      'nonceStr': nonceStr,
      'package': package,
      'signType': 'RSA',
      'paySign': sign,
    };
  }

  /// 4. 生成微信 V3 Header
  static String generateV3Header({
    required String method,
    required String url,
    required String body,
    required Map<String, String> config,
  }) {
    final timestamp = (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString();
    final nonce = const Uuid().v4().replaceAll('-', '');
    final message = '$method\n$url\n$timestamp\n$nonce\n$body\n';

    final rsaKey = crypton.RSAPrivateKey.fromPEM(config['privateKey']!);
    final signature = base64Encode(rsaKey.createSHA256Signature(Uint8List.fromList(utf8.encode(message))));

    return 'WECHATPAY2-SHA256-RSA2048 mchid="${config['mchId']}",nonce_str="$nonce",signature="$signature",timestamp="$timestamp",serial_no="${config['mchSerialNo']}"';
  }

  /// 5. 支付回调解密 (AES-GCM-256)
  static String decryptV3Notify({
    required String apiV3Key,
    required String nonce,
    required String associatedData,
    required String ciphertext,
  }) {
    final keyBytes = utf8.encode(apiV3Key);
    final nonceBytes = utf8.encode(nonce);
    final aadBytes = utf8.encode(associatedData);
    final cipherBytes = base64.decode(ciphertext);

    final gcm = GCMBlockCipher(AESEngine());
    gcm.init(false, AEADParameters(KeyParameter(keyBytes), 128, nonceBytes, aadBytes));
    return utf8.decode(gcm.process(cipherBytes));
  }

  /// 6. 手机号解密 (AES-CBC)
  static String decryptPhoneNumber({
    required String sessionKey,
    required String iv,
    required String encryptedData,
  }) {
    final String fixedKey = sessionKey.replaceAll(' ', '+');
    final String fixedIv = iv.replaceAll(' ', '+');
    final String fixedData = encryptedData.replaceAll(' ', '+');
    final key = enc.Key.fromBase64(fixedKey);
    final ivObj = enc.IV.fromBase64(fixedIv);
    final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.cbc));

    return encrypter.decrypt(enc.Encrypted.fromBase64(fixedData), iv: ivObj);
  }
  static void verifyNotifySignature({
    required String body,
    required Map<String, dynamic> headers,
    required String platformPublicKey,
  }) {
    // 1. 提取并校验 Header
    final timestamp = headers['wechatpay-timestamp']?.toString();
    final nonce = headers['wechatpay-nonce']?.toString();
    final signature = headers['wechatpay-signature']?.toString();

    if (timestamp == null || nonce == null || signature == null) {
      throw Exception('微信回调 Header 缺失: timestamp=$timestamp, nonce=$nonce, signature=${signature != null ? "exists" : "null"}');
    }

    // 2. 构造验签名串
    final message = '$timestamp\n$nonce\n$body\n';

    // 3. 验证逻辑 (不再使用 try-catch 包裹，让异常外抛)
    crypton.RSAPublicKey rsaPublicKey;
    try {
      rsaPublicKey = crypton.RSAPublicKey.fromPEM(platformPublicKey);
    } catch (e) {
      throw Exception('平台公钥格式错误 (PEM 解析失败): $e');
    }

    final Uint8List data = Uint8List.fromList(utf8.encode(message));
    Uint8List sigBytes;
    try {
      sigBytes = base64Decode(signature);
    } catch (e) {
      throw Exception('签名解析 Base64 失败: $e');
    }

    final isValid = rsaPublicKey.verifySHA256Signature(data, sigBytes);

    if (!isValid) {
      // 如果签名不匹配，打印出待签名原文，方便对比
      print('验签失败！待签名串原文:\n$message');
      throw AppException(message: '微信回调验签不匹配 (签名无效)', code: 401);
    }
  }
}