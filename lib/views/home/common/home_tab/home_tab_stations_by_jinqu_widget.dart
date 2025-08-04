import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_tab_stations_by_jinqu_controller.dart';
import 'home_tab_stations_with_brush_widget.dart';

class HomeTabStationsByJinquWidget extends HomeTabStationsWithBrushWidget {
  const HomeTabStationsByJinquWidget({super.key, required super.controllerTag});

  @override
  HomeTabStationsByJinquController get controller =>
      Get.find<HomeTabStationsByJinquController>(tag: controllerTag);

  @override
  List<Widget> headSilversBuilder(BuildContext context) {
    return [];
  }
}
