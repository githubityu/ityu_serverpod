import 'base_service.dart';

class HelloService extends BaseService {
  // 构造函数
  HelloService(super.session);

  /// ---------------------------------------------------------
  /// 万能分发器 (用于 RpcGatewayRoute / REST 接口)
  /// ---------------------------------------------------------
  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'hello' =>  hello(),
      _ => throw Exception('HelloService 不支持方法: $methodName'),
    };
  }

  /// ---------------------------------------------------------
  /// 1. 获取所有 API Key (只读操作，不记录审计日志)
  /// ---------------------------------------------------------
  String hello() {
    return "hello";
  }

}