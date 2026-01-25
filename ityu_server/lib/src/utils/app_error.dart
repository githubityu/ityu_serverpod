import 'dart:io';

import '../generated/exceptions/app_exception.dart';

enum AppError {
  // 基础错误
  unauthorized(401, '登录已失效，请重新登录'),
  forbidden(403, '权限不足，无法执行此操作'),
  notFound(404, '请求的资源不存在'),

  // 业务错误
  invalidPassword(400, '用户名或密码不正确'),
  userDisabled(403, '该账号已被禁用'),
  paramsError(400, '提交的数据格式不正确'),

  // 系统错误
  serverError(500, '服务器繁忙，请稍后再试');

  final int code;
  final String message;

  // 构造函数，类似 Java
  const AppError(this.code, this.message);
}

extension AppErrorThrower on AppError {
  /// 1. 确定失败，直接抛出 (Never 保证后续代码类型提升)
  Never throwIt({String? msg}) {
    throw AppException(
      message: msg ?? message,
      code: code,
    );
  }

  /// 2. 逻辑断言：不满足 [condition] 时抛出
  void assertIt(bool condition, {String? msg}) {
    if (!condition) throwIt(msg: msg);
  }

  /// 3. 非空校验：[value] 为空时抛出，返回非空对象
  T require<T>(T? value, {String? msg}) {
    if (value == null) throwIt(msg: msg);
    return value;
  }

  /// 4. 字符串非空白校验：处理 null、空串、纯空格
  String requireNotBlank(String? value, {String? msg}) {
    if (value == null || value.trim().isEmpty) throwIt(msg: msg);
    return value;
  }

  /// 5. 集合非空校验：处理 null 或 empty (List/Set/Map)
  T requireNotEmpty<T extends Iterable>(T? value, {String? msg}) {
    if (value == null || value.isEmpty) throwIt(msg: msg);
    return value;
  }

  /// 6. 谓词校验：对象不满足 [predicate] 时抛出，返回对象本身
  T check<T>(T value, bool Function(T value) predicate, {String? msg}) {
    if (!predicate(value)) throwIt(msg: msg);
    return value;
  }
  Future<File> requireFile(String path, {String? msg}) async {
    final file = File(path);
    if (!await file.exists()) {
      throwIt(msg: msg ?? '文件不存在: $path');
    }
    return file;
  }
}