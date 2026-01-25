import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../utils/app_error.dart';
import 'base_service.dart';
import 'package:path/path.dart' as p; // 建议在 pubspec.yaml 添加 path 包
class FileService extends BaseService {
  FileService(super.session);
  static const String _baseDir = '/app/assets/json_data';

  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'uploadFiles' => await uploadFiles(args),
      'readJson' => await readJson(args),
      _ => throw AppException(message: '文件模块不支持方法: $methodName', code: 400),
    };
  }

  /// 批量上传逻辑
  /// 批量文件上传逻辑优化版
  Future<List<String>> uploadFiles(Map<String, dynamic> args) async {
    // 1. 从配置文件读取限额
    final maxMb = int.tryParse(session.passwords['maxFileUploadMb'] ?? '10') ?? 10;
    final maxBytes = maxMb * 1024 * 1024;

    return await executeWithLog(
      actionName: '批量上传文件 (限额: ${maxMb}MB)',
      action: () async {
        // 2. 参数合法性校验 (建议使用你之前定义的 AppError 系统)
        final Map<String, ByteData> files = AppError.paramsError.require<Map<String, dynamic>>(
          args['files'],
          msg: '未接收到有效文件数据',
        ).cast<String, ByteData>();
        final String basePath = session.passwords['uploadPath'] ?? 'uploads';
        await Directory(basePath).create(recursive: true);
        // 4. 并发执行安全写入
        return await Future.wait(files.entries.map((entry) async {
          // 安全处理：防止文件名包含路径穿越字符
          final originalName = p.basename(entry.key);
          final byteData = entry.value;
          final bytes = byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes);

          // 大小硬检查
          AppError.paramsError.assertIt(
            bytes.length <= maxBytes,
            msg: '文件 "$originalName" 超过限制 ($maxMb MB)',
          );
          // 5. 获取安全后缀 (使用 p.extension)
          // p.extension 会返回包含点号的内容，如 ".jpg"
          String ext = _getSafeExtension(originalName, bytes);

          // 6. 生成唯一安全文件名并拼接路径 (使用 p.join 优化)
          final safeFileName = _generateSafeName(originalName, ext);

          // 【核心优化点】：直接使用 p.join 拼接，自动处理斜杠
          final fullPath = p.join(basePath, safeFileName);

          // 7. 安全写入
          final file = File(fullPath);
          final IOSink sink = file.openWrite();
          try {
            sink.add(bytes);
            await sink.flush();
          } finally {
            await sink.close();
          }
          session.log('文件上传成功: $safeFileName (${bytes.length} bytes)', level: LogLevel.debug);
          return safeFileName;
        }));
      },
    );
  }
   Future<dynamic> readJson(Map<String, dynamic> args) async {

    // 1. 参数校验：确保 fileName 存在且不为空字符串
    // 使用你定义的 AppError.requireNotBlank 扩展
    final String rawFileName = AppError.paramsError.requireNotBlank(
      args['fileName']?.toString(),
      msg: '参数 [fileName] 不能为空',
    );

    // 2. 安全处理：提取纯文件名，彻底杜绝路径穿越攻击 (Path Traversal)
    // 哪怕用户传 "../../config/passwords.yaml"，p.basename 也会把它变成 "passwords.yaml"
    final String safeFileName = p.basename(rawFileName);
    // 3. 构造完整路径
    final String filePath = p.join(_baseDir, safeFileName);
    final file = File(filePath);

    // 4. 文件存在校验
    // 使用你定义的 AppError.notFound.assertIt
    AppError.notFound.assertIt(
      await file.exists(),
      msg: '请求的数据文件 [$safeFileName] 不存在',
    );

    // 5. 读取并解析内容
    try {
      session.log('正在读取 JSON 文件: $filePath', level: LogLevel.debug);

      // 读取字符串内容
      final String content = await file.readAsString();

      // 如果文件很大，可以在这里加一个长度判断
      // if (content.length > 5 * 1024 * 1024) throw '文件过大';

      // 解析 JSON
      final dynamic decodedData = jsonDecode(content);

      return decodedData;

    } on FormatException catch (e) {
      // 专门捕获 JSON 格式不正确的异常
      AppError.paramsError.throwIt(msg: 'JSON 格式损坏或无效: $e');
    } catch (e) {
      // 捕获其他 IO 异常
      AppError.serverError.throwIt(msg: '文件读取发生意外: $e');
    }
  }


  /// 获取安全的后缀名
  String _getSafeExtension(String originalName, Uint8List bytes) {
    // 优先从文件名获取后缀
    String ext = p.extension(originalName).toLowerCase();
    // 可以在这里根据 bytes 的头信息校验真实的 MIME 类型
    return ext;
  }

  /// 生成绝对不重名且安全的文件名
  String _generateSafeName(String originalName, String ext) {
    // 移除原文件名的后缀
    String nameWithoutExt = p.basenameWithoutExtension(originalName);
    // 拼接时间戳防止重名
    String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    return '${nameWithoutExt}_$timestamp$ext';
  }
}