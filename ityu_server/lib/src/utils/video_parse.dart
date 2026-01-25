import 'dart:convert';
import 'dart:math';


import 'package:http/http.dart' as http;
import 'package:ityu_server/src/utils/app_error.dart';
import 'package:ityu_server/src/utils/utils.dart';

import '../generated/dtos/play_item.dart';
import 'iqiyi_helper.dart';

final userAgents = [
  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Safari/537.36',
  'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/118.0.0.0 Safari/537.36',
  'Mozilla/5.0 (iPhone; CPU iPhone OS 17_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.1 Mobile/15E148 Safari/604.1',
];

///
class VideoParse {
  ///
  static Future<List<PlayItem>> iQiyiParse(String cid) async {
    final entityId = Utils.calculateTvid(cid);
    final targetUrl = IqiyiApiHelper.generateBaseInfoUrl(entityId);
    final targetResponse = await http.get(
      Uri.parse(targetUrl),
    );

    if (targetResponse.statusCode == 200) {
      final data = json.decode(targetResponse.body) as Map<String, dynamic>;
      final playItems = parseIqiyiVideoUrls(data);
      return playItems;
    }
    return [];
  }

  ///
  static Future<List<PlayItem>> txParse(String cid, String vid) async {
    // 2. 准备请求数据
    final targetUrl =
        'https://pbaccess.video.qq.com/trpc.universal_backend_service.page_server_rpc.PageServer/GetPageData?vdevice_guid=${Utils.generateRandomHex()}&video_appid=3000010&vversion_name=8.2.96&vversion_platform=2';

    final headers = <String, String>{
      'accept': 'application/json',
      'User-Agent': userAgents[Random().nextInt(userAgents.length)],
      // 关键步骤 1: 告诉服务器你发送的是 JSON 数据
      'Content-Type': 'application/json; charset=UTF-8',
      'Referer': 'https://v.qq.com/',
      'Origin': 'https://v.qq.com/',
    };

    final body = <String, dynamic>{
      'page_params': {
        'req_from': 'web_vsite',
        'page_id': 'vsite_episode_list',
        'page_type': 'detail_operation',
        'id_type': '1',
        'cid': cid,
        'vid': vid,
        'detail_page_type': '1',
      },
      'has_cache': 1,
    };

// 发送请求
    final targetResponse = await http.post(
      Uri.parse(targetUrl),
      headers: headers,
      body: json.encode(body),
    );
    if (targetResponse.statusCode == 200) {
      final data = json.decode(targetResponse.body) as Map<String, dynamic>;
      final playItems = parseTencentVideoUrls(data);
      return playItems;
    }
    return [];
  }

  ///
  static List<PlayItem> parseTencentVideoUrls(
    Map<String, dynamic> decodedData,
  ) {
    final urls = <PlayItem>[];
    try {
      // 解析 JSON

      // 按照路径逐层深入提取数据
      final data = decodedData['data'];
      if (data == null) return urls;

      final moduleList = data['module_list_datas'] as List?;
      if (moduleList == null) return urls;

      for (final module in moduleList) {
        final moduleDatas = module['module_datas'] as List?;
        if (moduleDatas == null) continue;
        for (final subModule in moduleDatas) {
          final itemDataList = subModule['item_data_lists'];
          if (itemDataList == null) continue;

          final itemDatas = itemDataList['item_datas'] as List?;
          if (itemDatas == null) continue;

          // 核心提取逻辑
          for (final item in itemDatas) {
            final params = item['item_params'];
            if (params != null) {
              final cid = params['cid'] as String?;
              final vid = params['vid'] as String?;
              final playTitle = params['play_title'] as String?;
              final cTitleOutput = params['c_title_output'] as String?;

              if (cid != null &&
                  vid != null &&
                  cid.isNotEmpty &&
                  vid.isNotEmpty) {
                // 按照腾讯视频格式拼接 URL
                final fullUrl = 'https://v.qq.com/x/cover/$cid/$vid.html';
                urls.add(
                  PlayItem(
                    playTitle: '$playTitle',
                    cTitleOutput: '$cTitleOutput',
                    playUrl: fullUrl,
                  ),
                );
              }
            }
          }
        }
      }
    } catch (e) {
      AppError.serverError.throwIt(msg:'解析 JSON 出错: $e');
    }
    return urls;
  }

  ///
  static List<PlayItem> parseIqiyiVideoUrls(Map<String, dynamic> decodedData) {
    final urls = <PlayItem>[];

    try {
      // 1. 进入数据层并显式转换为 Map
      final data = decodedData['data'] as Map<String, dynamic>?;
      final template = data?['template'] as Map<String, dynamic>?;
      if (template == null) return urls;

      // 2. 显式转换 tabs 为 List
      final tabs = template['tabs'] as List?;
      if (tabs == null) return urls;

      for (final tab in tabs) {
        if (tab is! Map) continue; // 类型检查，确保 tab 是 Map

        // 显式转换 blocks 为 List
        final blocks = tab['blocks'] as List?;
        if (blocks == null) continue;

        for (final block in blocks) {
          if (block is! Map) continue; // 类型检查

          // 3. 寻找选集 Block (ID 为 selector_bk)
          if (block['bk_id'] != 'selector_bk') continue;

          // 显式转换 block['data'] 和 groupData
          final blockData = block['data'] as Map<String, dynamic>?;
          final groupData = blockData?['data'] as List?;
          if (groupData == null) continue;

          // 4. 遍历剧集分组（例如“第一部”、“第二部”）
          for (final group in groupData) {
            if (group is! Map) continue;

            final videosObj = group['videos'];
            // 只有当 videos 是一个 Map 时（代表包含当前页数据），才进行处理
            if (videosObj is Map) {
              final featurePaged = videosObj['feature_paged'] as Map?;
              if (featurePaged == null) continue;

              // 5. 遍历分页数据 (例如 "1-32")
              featurePaged.forEach((key, episodeList) {
                if (episodeList is List) {
                  for (final item in episodeList) {
                    if (item is! Map) continue;

                    final pageUrl = item['page_url'] as String?;
                    if (pageUrl == null || pageUrl.isEmpty) continue;

                    // 提取字段并处理类型转换
                    final title =
                        (item['short_display_name'] ?? item['title'] ?? '未知集数')
                            .toString();
                    final albumOrder =
                        (item['album_order'] ?? '').toString();
                    final qipuId = (item['qipu_id'] ?? '').toString();
                    final isVip = item['pay_mark'] == 1;

                    // 从 play_url 中正则提取 vid
                    var vid = '';
                    final playUrlStr = item['play_url'] as String?;
                    if (playUrlStr != null) {
                      vid = RegExp(r'vid=([^;]+)')
                              .firstMatch(playUrlStr)
                              ?.group(1) ??
                          '';
                    }

                    // 组合带参数的播放 URL
                    var finalUrl = pageUrl;
                    if (!finalUrl.contains('tvid=')) {
                      final connector =
                          finalUrl.contains('?') ? '&' : '?';
                      finalUrl += '${connector}tvid=$qipuId&vid=$vid';
                    }

                    urls.add(PlayItem(
                      playTitle: isVip ? '[VIP] $title' : title,
                      cTitleOutput: albumOrder,
                      playUrl: finalUrl,
                    ));
                  }
                }
              });
            }
          }
        }
      }
    } catch (e) {
      AppError.serverError.throwIt(msg:'爱奇艺深度解析出错: $e' );
    }
    return urls;
  }
}
