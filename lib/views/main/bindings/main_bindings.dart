import 'package:get/get.dart';
import 'package:mitao_app/views/home/followed/followed_controller.dart';
import 'package:mitao_app/views/mine/frontpage/controller/mine_tabconfig_controller.dart';

import '../../app_service.dart';
import '../../home/common/home_tab/home_tab_factory.dart';
import '../controllers/anime_tab_controller.dart';
import '../controllers/home_tab_controller.dart';
import '../controllers/main_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeTabController>(() => HomeTabController());
    Get.lazyPut<AnimeTabController>(() => AnimeTabController());
    Get.lazyPut<FollowedController>(() => FollowedController());
    Get.lazyPut<MineTabConfigController>(() => MineTabConfigController());

    final appService = Get.find<AppService>();
    for (final classify in appService.homeTabs) {
      HomeTabFactory.bind(classify);
    }
    for (final classify in appService.animeTabs) {
      HomeTabFactory.bind(classify);
    }
  }
}
