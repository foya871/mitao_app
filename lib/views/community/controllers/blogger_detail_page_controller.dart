import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/classify_model.dart';
import 'package:mitao_app/model/user/user_info_model.dart';

class BloggerDetailPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  UserInfo userInfo = UserInfo.fromJson({});
  bool _requesting = false;
  var userId = 0;
  List<ClassifyModel> tabs = [];
  late TabController tabController;

  /// 获取信息
  Future getInfoById(int userId) async {
    try {
      final s = await httpInstance.post(
          url: "user/base/info",
          body: {"userId": userId},
          complete: UserInfo.fromJson);
      if (s is UserInfo == false) {
        return;
      }
      userInfo = s;
      if (userInfo.infoNum! > 0) {
        tabs.add(ClassifyModel.setData('资讯', 1));
      }
      if (userInfo.longVideoNum! > 0) {
        tabs.add(ClassifyModel.setData('视频', 2));
      }
      if (userInfo.playlistNum! > 0) {
        tabs.add(ClassifyModel.setData('播单', 3));
      }
      if (userInfo.dynNum! > 0) {
        tabs.add(ClassifyModel.setData('帖子', 4));
      }
      if (userInfo.shortVideoNum! > 0) {
        tabs.add(ClassifyModel.setData('抖阴', 5));
      }
      tabController = TabController(length: tabs.length, vsync: this);
      update();
    } catch (_) {}
  }

  Future focus() async {
    if (_requesting) {
      return;
    }
    _requesting = true;

    final ok = await Api.toogleAttentionUser(userInfo.userId!,
        attention: userInfo.attentionHe!);
    _requesting = false;
    if (!ok) return;
    userInfo.attentionHe = !userInfo.attentionHe!;
    update();
  }

  void resetData() {
    userId = int.tryParse(Get.parameters['userId'] ?? '') ?? 0;
    getInfoById(userId);
  }
}
