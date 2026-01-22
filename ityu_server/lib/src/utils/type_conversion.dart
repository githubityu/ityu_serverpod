// lib/src/utils/type_conversion.dart

extension DynamicIntConversion on dynamic {
  /// 将 dynamic 转换为 int，如果失败则返回 [defaultValue]
  int toInt({int defaultValue = 0}) {
    if (this == null) return defaultValue;
    if (this is int) return this as int;

    // 尝试解析字符串
    return int.tryParse(this.toString()) ?? defaultValue;
  }
}