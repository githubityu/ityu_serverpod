import 'dart:convert';
import 'dart:typed_data';
import 'package:mime/mime.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/exceptions/app_exception.dart';
import '../services/base_service.dart';
import '../services/service_extensions.dart';
import 'app_error.dart';


class RpcRequestInfo {
  final String module;
  final String method;
  final BaseService? service;
  RpcRequestInfo({required this.module, required this.method, this.service});
}

class RpcParser {
  /// 1. 统一路径解析逻辑
  ///     final segments = request.url.pathSegments;
  /// 兼容格式：/api/v1/rpc/moduleName/methodName
  static RpcRequestInfo parseFromPath(Session session, String fullPath) {
    // 将路径转为 segments (去掉开头的斜杠并分割)
    // 比如 "/api/v1/authMy/seed" -> ["api", "v1", "authMy", "seed"]
    final segments = fullPath.startsWith('/')
        ? fullPath.substring(1).split('/')
        : fullPath.split('/');

    if (segments.length < 2) return RpcRequestInfo(module: '', method: '');

    final module = segments[segments.length - 2];
    final method = segments[segments.length - 1];
    final service = session.getService(module);

    return RpcRequestInfo(module: module, method: method, service: service);
  }
  static RpcRequestInfo parsePath(Session session, Request request) {
    final segments = request.url.pathSegments;

    // 安全校验：路径至少要有 [module, method] 两段
    if (segments.length < 2) {
      return RpcRequestInfo(module: '', method: '');
    }

    final module = segments[segments.length - 2];
    final method = segments[segments.length - 1];

    // 利用之前的 Expando 缓存扩展获取 Service 实例
    final service = session.getService(module);

    return RpcRequestInfo(module: module, method: method, service: service);
  }

  /// 2. 统一 Body 参数解析逻辑
  /// 核心亮点：同时支持标准 JSON 和 微信小程序常用的 Multipart 文件上传
  static Future<Map<String, dynamic>> parseBody(Request request,Session session) async {
    final contentType = request.headers['content-type']?.firstOrNull ?? '';

    // --- 情况 A: 处理 Multipart (文件上传) ---
    if (contentType.contains('multipart/form-data')) {
      final boundary = _extractBoundary(contentType);
      if (boundary == null) {
        AppError.paramsError.throwIt(msg: '无效的 Multipart 边界(Boundary)');
      }

      final transformer = MimeMultipartTransformer(boundary);
      // request.read() 是拿到原始字节流，这是最 Serverpod 的做法
      final parts = transformer.bind(request.read());

      Map<String, ByteData> files = {};
      Map<String, dynamic> fields = {};
      final maxMb = int.tryParse(session.passwords['maxFileUploadMb'] ?? '10') ?? 10;
      final maxBytes = maxMb * 1024 * 1024;
      await for (var part in parts) {
        final contentDisposition = part.headers['content-disposition'] ?? '';

        // 提取文件名 (如果是文件字段)
        final filename = RegExp(r'filename="([^"]+)"').firstMatch(contentDisposition)?.group(1);
        // 提取字段名
        final fieldName = RegExp(r'name="([^"]+)"').firstMatch(contentDisposition)?.group(1);

        if (filename != null && fieldName != null) {
          // 收集文件字节
          final builder = BytesBuilder(copy: false);
          int currentSize = 0;
          await for (final chunk in part) {
            currentSize += chunk.length;
            if (currentSize > maxBytes) {
              // 重点：一旦超过限制，立即抛出异常并停止读取流
              throw AppException(
                message: '文件大小超过限制 ($maxMb MB)',
                code: 413,
              );
            }
            builder.add(chunk);
          }
          final bytes = builder.takeBytes();
          files[filename] = ByteData.view(bytes.buffer, bytes.offsetInBytes, bytes.length);
        } else if (fieldName != null) {
          // 收集普通文本字段
          final value = await utf8.decodeStream(part);
          fields[fieldName] = value;
        }
      }

      // 合并返回：既包含文件，也包含普通表单字段
      return {...fields, 'files': files};
    }
    // --- 情况 B: 处理标准 JSON ---
    else {
      final body = await request.readAsString();
      if (body.isEmpty) return {};
      try {
        return jsonDecode(body) as Map<String, dynamic>;
      } catch (e) {
        AppError.paramsError.throwIt(msg: 'JSON 解析失败: $e');
      }
    }
  }

  /// 内部辅助：精准提取 Boundary 字符串
  static String? _extractBoundary(String contentType) {
    final match = RegExp(r'boundary=(?:"([^"]+)"|([^;]+))').firstMatch(contentType);
    return match?.group(1) ?? match?.group(2);
  }
}