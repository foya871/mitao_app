import 'package:circular_buffer/circular_buffer.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app_service.dart';

class AnimeTabController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  final tabHistories = CircularBuffer<int>(5);
  final _classifyIdToTabIndex = <int, int>{};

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

  @override
  void onInit() {
    final appService = Get.find<AppService>();
    tabController =
        TabController(length: appService.animeTabs.length, vsync: this);
    tabController.addListener(() {
      tabHistories.add(tabController.index);
    });
    tabHistories.add(tabController.index);

    appService.animeTabs.forEachIndexed((i, e) {
      if (_classifyIdToTabIndex.containsKey(e.classifyId)) {
        return;
      }
      _classifyIdToTabIndex[e.classifyId] = i;
    });
    super.onInit();
  }
}
