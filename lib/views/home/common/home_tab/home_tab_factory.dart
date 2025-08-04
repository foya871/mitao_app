import 'package:get/get.dart';

import '../../../../model/classify/classify_models.dart';
import '../../../../utils/enum.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_stations_by_jinqu_controller.dart';
import 'home_tab_stations_by_jinqu_widget.dart';
import 'home_tab_stations_general_controller.dart';
import 'home_tab_stations_general_widget.dart';
import 'home_tab_stations_tuijian_controller.dart';
import 'home_tab_stations_tuijian_widget.dart';
import 'home_tab_stations_with_collections_controller.dart';
import 'home_tab_stations_with_collections_widget.dart';
import 'home_tab_videos_by_latest_controller.dart';
import 'home_tab_videos_by_latest_widget.dart';
import 'home_tab_videos_with_sorting_collections_controller.dart';
import 'home_tab_videos_with_sorting_collections_widget.dart';
import 'home_tab_content_wh_controller.dart';
import 'home_tab_content_wh_widget.dart';

abstract class HomeTabFactory {
  static HomeTabBaseWidget create(
    int classifyId,
    HomeClassifyType classifyType,
  ) {
    final tag = _tagBuilder(classifyId);
    return switch (classifyType) {
      HomeClassifyTypeEnum.stationsByTuiJian =>
        HomeTabStationsTuijianWidget(controllerTag: tag),
      HomeClassifyTypeEnum.vidoesByLatest =>
        HomeTabVideosByLatestWidget(controllerTag: tag),
      HomeClassifyTypeEnum.stations =>
        HomeTabStationsGeneralWidget(controllerTag: tag),
      HomeClassifyTypeEnum.contentWh =>
        HomeTabContentWhWidget(controllerTag: tag),
      HomeClassifyTypeEnum.videosWithSortingAndCollections =>
        HomeTabVideosWithSortingCollectionsWidget(controllerTag: tag),
      HomeClassifyTypeEnum.stationsWithCollections =>
        HomeTabStationsWithCollectionsWidget(controllerTag: tag),
      HomeClassifyTypeEnum.stationsByJinQu =>
        HomeTabStationsByJinquWidget(controllerTag: tag),
      _ => HomeTabStationsTuijianWidget(controllerTag: tag),
    };
  }

  static String _tagBuilder(int classifyId) => '$classifyId';

  static void bind(ClassifyModel classify) {
    final tag = _tagBuilder(classify.classifyId);
    switch (classify.type) {
      case HomeClassifyTypeEnum.stationsByTuiJian:
        Get.lazyPut(
          () => HomeTabStationsTuijianController(classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.vidoesByLatest:
        Get.lazyPut(
          () => HomeTabVideosByLatestController(classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.stations:
        Get.lazyPut(
          () => HomeTabStationsGeneralController(classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.contentWh:
        Get.lazyPut(
          () => HomeTabContentWhController(classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.videosWithSortingAndCollections:
        Get.lazyPut(
          () => HomeTabVideosWithSortingCollectionsController(classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.stationsWithCollections:
        Get.lazyPut(
          () => HomeTabStationsWithCollectionsController(classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.stationsByJinQu:
        Get.lazyPut(
          () => HomeTabStationsByJinquController(classify),
          tag: tag,
        );
        break;

      default:
        assert(false, 'unknown classifyType ${classify.type}');
    }
  }
}
