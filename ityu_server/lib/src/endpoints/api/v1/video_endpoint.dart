import 'dart:convert';
import 'package:ityu_server/src/services/service_extensions.dart';
import 'package:serverpod/serverpod.dart';
import '../../../generated/dtos/video_item.dart';

class VideoEndpoint extends Endpoint {
  /// 方案 1：通用代理接口 (解决 Web 跨域请求文本数据)
  /// 客户端调用：client.video.proxy(url: "https://api.thirdparty.com/data")
  Future<String> proxy(Session session, String? url) async {
    return session.tool.proxy(url);
  }

  /// 方案 2：特定业务代理 (你之前的逻辑，直接返回解析好的模型)
  Future<List<VideoItem>> parse(Session session, String? url) async {
    // 这里其实已经解决了跨域问题，因为数据是通过 Serverpod 中转的
    return session.tool.parseVideo(url);
  }
}
