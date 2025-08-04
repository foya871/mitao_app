import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_tab_stations_general_controller.dart';
import 'home_tab_stations_with_brush_widget.dart';

class HomeTabStationsGeneralWidget extends HomeTabStationsWithBrushWidget {
  const HomeTabStationsGeneralWidget({super.key, required super.controllerTag});

  @override
  HomeTabStationsGeneralController get controller =>
      Get.find<HomeTabStationsGeneralController>(tag: controllerTag);

  @override
  List<Widget> headSilversBuilder(BuildContext context) {
    return [];
  }
}
