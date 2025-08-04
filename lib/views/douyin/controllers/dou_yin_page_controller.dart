import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DouYinPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  static final tabs = ['发现', '推荐'];
  static const tabIndexDiscover = 0;
  static const tabIndexRec = 1;
  late final TabController tabController;
  @override
  void onInit() {
    tabController = TabController(
      length: tabs.length,
      vsync: this,
      initialIndex: tabIndexRec,
    );

    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
