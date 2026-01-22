import 'dart:io';
import 'package:serverpod/serverpod.dart';

// --- 1. 业务常量 (全量保留) ---
const int SUCCESS = 0; // 成功
const int ERROR_REQ = 4; // 请求错误
const int ERROR_RES = 7; // 响应错误

// --- 2. 数据包装类 ---
class ResponseData {
  final bool success;
  final dynamic data;
  final String msg;
  final int code;
  final int? total;

  const ResponseData({
    required this.success,
    required this.data,
    required this.msg,
    required this.code,
    this.total,
  });

  /// 将包装类转换为 Map，交由 Serverpod 进行最后的 JSON 序列化
  Map<String, dynamic> toJson() => {
    'success': success,
    'code': code,
    'msg': msg,
    'data': data, // 这里的 data 即使是 List<AppUser>，Serverpod 也能处理
    if (total != null) 'total': total,
  };
}

// --- 3. 响应工具类 (Rt) ---
class Rt {
  /// 核心底层方法：构建 Serverpod 标准 Response 对象
  static Response responseJson({
    required ResponseData body,
    int statusCode = HttpStatus.ok,
  }) {
    return Response(
      // 修正点：Serverpod 3.x 要求使用命名参数 statusCode:
      statusCode,
      body: Body.fromString(
        // 核心亮点：使用 SerializationManager.encode 处理整个 Map
        // 这能保证 data 里的自定义模型对象（如 AppUser, Order）被正确序列化
        SerializationManager.encode(body.toJson()),
        mimeType: MimeType.json,
      ),
    );
  }

  // ================= 成功系列 =================

  static Response ok() => responseJson(
    body: const ResponseData(
      success: true,
      data: '',
      msg: '操作成功',
      code: SUCCESS,
    ),
  );

  static Response okWithMessage(String message) => responseJson(
    body: ResponseData(success: true, data: '', msg: message, code: SUCCESS),
  );

  static Response okWithData(dynamic data) => responseJson(
    body: ResponseData(success: true, data: data, msg: '查询成功', code: SUCCESS),
  );

  static Response okWithDetailed(dynamic data, String message) => responseJson(
    body: ResponseData(success: true, data: data, msg: message, code: SUCCESS),
  );

  /// 特供：适配 AntD ProTable 等前端表格组件
  static Response okWithTable(dynamic data, int total, {String msg = '查询成功'}) =>
      responseJson(
        body: ResponseData(
          success: true,
          data: data,
          total: total,
          msg: msg,
          code: SUCCESS,
        ),
      );

  // ================= 失败系列 =================

  /// 用于 400 Bad Request
  static Response failReq(String message) => responseJson(
    statusCode: HttpStatus.badRequest,
    body: ResponseData(success: false, data: '', msg: message, code: ERROR_REQ),
  );

  /// 用于普通业务失败 (200 OK，但 success 为 false)
  static Response failWithMessage(String message) => responseJson(
    body: ResponseData(success: false, data: '', msg: message, code: ERROR_RES),
  );

  /// 包含详细错误数据 (如字段校验结果)
  static Response failWithDetailed(dynamic data, String message) =>
      responseJson(
        body: ResponseData(
          success: false,
          data: data,
          msg: message,
          code: ERROR_RES,
        ),
      );

  /// 强制指定 HTTP 状态码
  static Response failWithStatusCode(int statusCode, String message) =>
      responseJson(
        statusCode: statusCode,
        body: ResponseData(
          success: false,
          data: '',
          msg: message,
          code: ERROR_RES,
        ),
      );

  /// 供自定义 Code
  static Response failWithStatusMessage(int status, String message) =>
      responseJson(
        body: ResponseData(
          success: false,
          data: '',
          msg: message,
          code: status,
        ),
      );
}
