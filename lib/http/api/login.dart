/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-23 14:22:34
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-29 15:53:41
 * @FilePath: /mitao_app/lib/src/http/api/login.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/advertisements/ad_resp_model.dart';
import 'package:mitao_app/model/line/lineModel.dart';
import 'package:mitao_app/model/user/user_info_model.dart';
import 'package:mitao_app/views/storage_service.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart' hide Response;
import 'package:mitao_app/utils/conditional_future.dart';
import 'package:mitao_app/utils/logger.dart';

final us = Get.find<UserService>();
final storageService = Get.find<StorageService>();

///粘贴板内容
Future<String?> _fetchContentsFromPasteBoard() async {
  String? params;
  if (kIsWeb) {
    var ppp = Uri.base.queryParameters;
    params = jsonEncode(ppp).toString();
    return params;
  } else {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      if (data != null && data.text != null && data.text!.isNotEmpty) {
        params = data.text;
        logger.d('text from paste board >>> $params');
        return params;
      }
    } catch (e) {
      logger.e('Failed to get clipboard data: $e');
    }
  }
  return params;
}

//登录
Future<bool> login(String deviceId) async {
  final content = await _fetchContentsFromPasteBoard();
  try {
    final resp = await httpInstance.post<UserInfo>(
        url: "user/traveler",
        body: {
          "deviceId": deviceId,
          'code': content,
          'chCode': const String.fromEnvironment('CHANNEL')
        },
        complete: UserInfo.fromJson);
    if (resp == null || resp is UserInfo == false) return false;
    storageService.saveUserInfo(resp);
    await webSelectline(resp);
    us.getOnlineService();
    return true;
  } catch (_) {
    return false;
  }
}

//拉取广告
Future<bool> fecthAllAds() async {
  try {
    AdRspModel? ads = await httpInstance.get<AdRspModel>(
        url: 'sys/advertisement/list', complete: AdRspModel.fromJson);
    if (ads == null) return false;
    final t = DateTime.now().millisecondsSinceEpoch;
    final advertisementInfos = ads.advertisementInfos ?? [];
    // 过滤掉过期广告
    List<AdvertisementInfos> unOverdueAds = advertisementInfos
        .where((v) => DateTime.parse(v.adStopTime!).millisecondsSinceEpoch > t)
        .toList();
    ads.advertisementInfos = unOverdueAds;
    final localStore = Get.find<StorageService>();
    localStore.saveAds(ads);
    return true;
  } catch (e) {
    return false;
  }
}

// 图片视频cdn上报
void useFetchLineReport(params) async {
  await httpInstance.post(url: 'sys/reportCdnSelect', body: params);
}

Future<int?> _webSelectFastestLine(List<String> domains) async {
  final option = BaseOptions(connectTimeout: const Duration(seconds: 10));
  final futures = domains.map((e) async {
    try {
      return await Dio(option).get(e);
    } catch (e) {
      return Future.value(null);
    }
  }).toList();
  final fatest = await ConditionalFuture<Response?>(
    futures,
    (res) =>
        res != null &&
        res.statusCode != null &&
        res.statusCode! >= 200 &&
        res.statusCode! < 300,
  ).anyIndexed();

  if (fatest == null) return null;
  return fatest.item1;
}

//图片视频选线
Future webSelectline(UserInfo user) async {
  try {
    final webline = await httpInstance.get<LineModel>(
      url: 'sys/getImgAndVideoCdnList',
      complete: LineModel.fromJson,
    );
    if (webline is LineModel) {
      final imgCdn = webline.imgCdnList ?? [];
      final videoCdn = webline.videoCdnList ?? [];
      final List<String> domains = imgCdn.map((v) => v.url.toString()).toList();
      final result = await Future.wait([
        _webSelectFastestLine(imgCdn.map((e) => e.domain ?? '').toList()),
        _webSelectFastestLine(videoCdn.map((e) => e.domain ?? '').toList()),
      ]);
      final imgFastest = result[0] != null ? imgCdn[result[0]!] : null;
      final videFastest = result[1] != null ? videoCdn[result[1]!] : null;

      if (imgFastest != null) {
        if (imgFastest.url!.isNotEmpty) {
          domains.remove(imgFastest.url);
          storageService.setDomians(domains);
        }
        user.imgDomain = imgFastest.url;
        // 更新用户信息-图片域名
        storageService.saveUserInfo(user);
      }
      final params = {
        'imgCdnId': imgFastest?.id ?? '',
        'videoCdnId': videFastest?.id ?? ''
      };
      if (params['imgCdnId'] != '' || params['videoCdnId'] != '') {
        useFetchLineReport(params);
      }
    }
  } catch (e) {
    logger.d('webSelectLine exception $e');
  }
}
