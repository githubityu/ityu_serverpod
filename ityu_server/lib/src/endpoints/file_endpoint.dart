import 'dart:typed_data';

import 'package:serverpod/server.dart';

import '../services/service_extensions.dart';

class UploadEndpoint extends Endpoint {
  Future<List<String>> upload(
    Session session,
    List<ByteData> files,
    List<String> names,
  ) async {
    // 这里塞入的是原始 ByteData 列表，Serverpod 内部不会将其转为 Base64
    return await session.file.uploadFiles({
      'files': files,
    });
  }
}
