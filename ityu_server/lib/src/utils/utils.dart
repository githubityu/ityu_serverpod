import 'dart:math';

class Utils {
  static String generateRandomHex({int length = 32}) {
    final random = Random();
    const chars = '0123456789abcdef';
    return List.generate(length, (index) => chars[random.nextInt(16)]).join();
  }


  ///
  static String calculateTvid(String pageId) {
    try {
      // 2. 将 36 进制转换为 BigInt (Web端安全做法)
      final  decoded = _base36ToBigInt(pageId);
      // 3. 定义 XOR KEY 为 BigInt
      final  xorKey = BigInt.parse('75706971676c', radix: 16);
      // 4. 执行异或运算
      var tvid = decoded ^ xorKey;
      // 5. 偏移量逻辑
      if (tvid < BigInt.from(900000)) {
        tvid = BigInt.from(100) * (tvid + BigInt.from(900000));
      }
      return tvid.toString();
    } catch (e) {
      return '';
    }
  }
  static BigInt _base36ToBigInt(String input) {
    var result = BigInt.zero;
    var digits = '0123456789abcdefghijklmnopqrstuvwxyz';
    for (var char in input.toLowerCase().split('')) {
      var digitValue = digits.indexOf(char);
      result = result * BigInt.from(36) + BigInt.from(digitValue);
    }
    return result;
  }

  ///判断微信code 是否正确
  static bool isCodeFormatValid(String code) {
    if (code.isEmpty) return false;
    // 微信 code 通常由字母、数字组成，且长度在 16-128 之间
    final reg = RegExp(r'^[a-zA-Z0-9_-]{16,128}$');
    return reg.hasMatch(code);
  }
}