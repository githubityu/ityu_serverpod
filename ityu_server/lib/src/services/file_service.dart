import 'dart:io';
import 'dart:typed_data';
import 'package:mime/mime.dart';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../utils/app_error.dart';
import 'base_service.dart';

class FileService extends BaseService {
  FileService(super.session);

  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'uploadFiles' => await uploadFiles(args),
      _ => throw AppException(message: '文件模块不支持方法: $methodName', code: 400),
    };
  }

  /// 批量上传逻辑
  /// 批量文件上传逻辑优化版
  Future<List<String>> uploadFiles(Map<String, dynamic> args) async {
    // 1. 从配置文件读取限额（默认 10MB）
    final maxMb = int.tryParse(session.passwords['maxFileUploadMb'] ?? '10') ?? 10;
    final maxBytes = maxMb * 1024 * 1024;

    return await executeWithLog(
      actionName: '批量上传文件 (限额: ${maxMb}MB)',
      action: () async {
        // 2. 参数合法性校验
        final filesRaw = args['files'];
        if (filesRaw == null || filesRaw is! Map) {
          AppError.paramsError.throwIt(msg: '未接收到有效文件数据');
        }
        final files = filesRaw.cast<String, ByteData>();

        // 3. 上传路径环境适配
        final sep = Platform.pathSeparator;
        String basePath = session.passwords['uploadPath'] ?? 'uploads';
        if (!basePath.endsWith(sep)) basePath = '$basePath$sep';

        final uploadDir = Directory(basePath);
        if (!await uploadDir.exists()) {
          await uploadDir.create(recursive: true);
        }

        // 4. 并发执行安全写入
        return await Future.wait(files.entries.map((entry) async {
          final originalName = entry.key;
          final byteData = entry.value;
          final bytes = byteData.buffer.asUint8List();

          // 【参考优化点 1】：硬性大小检查
          // 防止绕过前端限制发送的巨型文件
          if (bytes.length > maxBytes) {
            throw AppException(
                message: '文件 "$originalName" 超过大小限制 ($maxMb MB)',
                code: 413 // Payload Too Large
            );
          }

          // 5. 获取并清理后缀
          String ext = _getSafeExtension(originalName, bytes);

          // 6. 生成唯一安全文件名
          final safeFileName = _generateSafeName(originalName, ext);
          final fullPath = '$basePath$safeFileName';

          // 【参考优化点 2】：安全写入
          // 使用 File.openWrite 配合 sink 是处理 IO 的更稳健方式
          final file = File(fullPath);
          final IOSink sink = file.openWrite();
          try {
            sink.add(bytes);
            await sink.flush(); // 确保缓冲区数据完全写入磁盘
          } finally {
            await sink.close(); // 必须关闭，否则会导致文件句柄泄露
          }

          session.log('文件上传成功: $safeFileName (${bytes.length} bytes)', level: LogLevel.debug);
          return safeFileName;
        }));
      },
    );
  }

  // --- 内部助手方法 ---

  /// 获取安全的后缀名
  String _getSafeExtension(String fileName, Uint8List bytes) {
    if (fileName.contains('.')) {
      return '.${fileName.split('.').last.toLowerCase()}';
    }
    final mimeType = lookupMimeType(fileName, headerBytes: bytes);
    final ext = extensionFromMime(mimeType ?? '');
    return ext != null ? '.$ext' : '.bin';
  }

  /// 生成绝对不重名且安全的文件名
  String _generateSafeName(String original, String ext) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomStr = const Uuid().v4().substring(0, 8);
    // 只保留基础字符，防止文件名特殊符号引发系统路径解析错误
    final cleanName = original.split('.').first.replaceAll(RegExp(r'[^\w-]'), '_');
    return '${timestamp}_${randomStr}_$cleanName$ext';
  }
}