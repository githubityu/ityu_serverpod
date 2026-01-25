import 'dart:convert';

import 'package:ityu_server/src/utils/audit_logger.dart';

import '../generated/dtos/play_item.dart';
import '../generated/dtos/video_item.dart';
import '../utils/app_error.dart';
import '../utils/video_parse.dart';
import 'base_service.dart';
import 'package:http/http.dart' as http;

class ToolService extends BaseService {
  // 构造函数
  ToolService(super.session);

  /// ---------------------------------------------------------
  /// 万能分发器 (用于 RpcGatewayRoute / REST 接口)
  /// ---------------------------------------------------------
  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'proxy' => proxy(args['url']),
      'parseVideo' => parseVideo(args['url']),
      'parsePlayItems' => parsePlayItems(args),
      _ => throw Exception('HelloService 不支持方法: $methodName'),
    };
  }

  Future<String> proxy(String? url) async {
    final validUrl = AppError.paramsError.requireNotBlank(
      url,
      msg: '代理 URL 不能为空',
    );
    try {
      // 服务器端发起请求，没有跨域限制
      final response = await http.get(Uri.parse(validUrl));
      AppError.notFound.assertIt(
        response.statusCode == 200,
        msg: '代理请求失败: ${response.statusCode}',
      );
      // 直接返回原始字符串（无论是 JSON、XML 还是 HTML）
      return response.body;
    } catch (e) {
      throw AppError.serverError.throwIt(msg: '代理访问异常: ${e.toString()}');
    }
  }

  Future<List<VideoItem>> parseVideo(String? url) async {
    // 这里其实已经解决了跨域问题，因为数据是通过 Serverpod 中转的
    final rawData = await proxy(url);
    try {
      final jsonList = json.decode(rawData) as List;
      return jsonList
          .map(
            (item) => VideoItem(
              name: "${item['name']}",
              type: int.tryParse("${item['type']}") ?? 0,
              url: "${item['url']}",
            ),
          )
          .toList();
    } catch (e) {
      throw AppError.paramsError.throwIt(msg: '数据格式解析失败');
    }
  }

  Future<List<PlayItem>> parsePlayItems(Map<String, dynamic> args) async {
    // 1. 提取并校验 type (必须是非空字符串)
    final String type = AppError.paramsError.requireNotBlank(
      args['type']?.toString(),
      msg: '参数 [type] 不能为空 (qq/iqiyi)',
    );

    final List<PlayItem> playItems = [];

    // 2. 根据类型执行不同的解析逻辑
    switch (type) {
      case 'qq':
        // 腾讯视频逻辑：cid 和 vid 缺一不可
        final cid = AppError.paramsError.requireNotBlank(
          args['cid'],
          msg: '腾讯视频解析缺少 cid',
        );
        final vid = AppError.paramsError.requireNotBlank(
          args['vid'],
          msg: '腾讯视频解析缺少 vid',
        );

        session.logEvent('执行腾讯视频解析: cid=$cid, vid=$vid');
        playItems.addAll(await VideoParse.txParse(cid, vid));
        break;

      case 'iqiyi':
        // 爱奇艺逻辑：只需要 cid
        final cid = AppError.paramsError.requireNotBlank(
          args['cid'],
          msg: '爱奇艺解析缺少 cid',
        );
        session.logEvent('执行爱奇艺解析: cid=$cid');
        playItems.addAll(await VideoParse.iQiyiParse(cid));
        break;

      default:
        // 如果传了不支持的类型，直接抛出异常
        AppError.paramsError.throwIt(msg: '暂不支持的视频类型: $type');
    }

    // 3. 校验结果
    if (playItems.isEmpty) {
      session.logEvent('视频解析未获得有效地址: $args');
    }

    return playItems;
  }
}
