import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'home_tab_videos_with_only_sorting_controller.dart';
import 'home_tab_videos_with_sorting_widget.dart';

class HomeTabVideosWithOnlySortingWidget
    extends HomeTabVideosWithSortingWidget {
  const HomeTabVideosWithOnlySortingWidget(
      {super.key, required super.controllerTag});

  @override
  HomeTabVideosWithOnlySortingController get controller =>
      Get.find<HomeTabVideosWithOnlySortingController>(tag: controllerTag);

  @override
  List<Widget> headSilversBuilder(BuildContext context) {
    return [];
  }
}
