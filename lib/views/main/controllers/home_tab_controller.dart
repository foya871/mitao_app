/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-02 08:59:02
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-14 14:55:55
 * @FilePath: /mitao_app/lib/src/views/main/controllers/home_tab_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:circular_buffer/circular_buffer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app_service.dart';
import 'package:collection/collection.dart';

class HomeTabController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  final tabHistories = CircularBuffer<int>(5);
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final isFabVisible = true.obs;
  final _classifyIdToTabIndex = <int, int>{};
  final adshow = true.obs;
  void toLastTab() {
    const notFound = -404;
    final to = tabHistories.lastWhere((e) => e != tabController.index,
        orElse: () => notFound);
    if (to == notFound) {
      tabController.index = 0;
    } else {
      tabController.index = to;
    }
  }

  void toClassifyIdTab(int classifyId) {
    final index = _classifyIdToTabIndex[classifyId];
    if (index != null) {
      if (tabController.index == index) return;
      tabController.index = index;
    }
  }

  void closeAd() {
    adshow.value = false;
  }

  @override
  void onInit() {
    final appService = Get.find<AppService>();
    tabController =
        TabController(length: appService.homeTabs.length, vsync: this);
    tabController.addListener(() {
      tabHistories.add(tabController.index);
    });
    tabHistories.add(tabController.index);
    appService.homeTabs.forEachIndexed((i, e) {
      if (_classifyIdToTabIndex.containsKey(e.classifyId)) {
        return;
      }
      _classifyIdToTabIndex[e.classifyId] = i;
    });
    super.onInit();
  }
}
