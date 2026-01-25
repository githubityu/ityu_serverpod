import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:ityu_server/src/utils/utils.dart';

class IqiyiApiHelper {
  static const String SECRET_KEY = 'howcuteitis';

  /// 生成爱奇艺 base_info 的完整请求 URL
  static String generateBaseInfoUrl(String entityId) {
    // 1. 准备所有参数 (按照你提供的示例链接参数)
    final params = <String, String>{
      'entity_id': entityId,
      'device_id': Utils.generateRandomHex(),
      'auth_cookie': '',
      'user_id': '0',
      'vip_type': '-1',
      'vip_status': '0',
      'conduit_id': '',
      'pcv': '14.012.24265',
      'app_version': '14.012.24265',
      'ext': '',
      'app_mode': 'standard',
      'scale': '100',
      'timestamp': DateTime.now().millisecondsSinceEpoch.toString(),
      'src': 'pca_tvg',
      'os': '',
      'ad_ext': '{"r":"2.10.1-ares6-pure"}',
    };

    // 2. 生成签名 (Sign)
    final String sign = _createSign(params);
    params['sign'] = sign;

    // 3. 使用 Uri 类构建完整 URL (自动处理 URL 编码)
    final uri = Uri.https('mesh.if.iqiyi.com', '/tvg/v2/lw/base_info', params);

    return uri.toString();
  }

  /// 内部方法：实现 JS 中的 _createSign 逻辑
  static String _createSign(Map<String, String> params) {
    // a. 按 Key 字典序排序
    final sortedKeys = params.keys.toList()..sort();

    // b. 拼接参数字符串 (key1=value1&key2=value2...)
    final paramString = sortedKeys.map((key) {
      final value = params[key] ?? '';
      return '$key=$value';
    }).join('&');

    // c. 附加密钥: &secret_key=howcuteitis
    final String signString = '$paramString&secret_key=$SECRET_KEY';

    // d. 计算 MD5 并转大写
    return md5.convert(utf8.encode(signString)).toString().toUpperCase();
  }
}
