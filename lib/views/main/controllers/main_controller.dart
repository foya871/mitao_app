/*
 * @Author: wangdazhuang
 * @Date: 2024-09-12 10:13:12
 * @LastEditTime: 2024-09-23 20:41:55
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/main/controllers/main_controller.dart
 */
import 'package:get/get.dart';
import 'package:mitao_app/utils/enum.dart';

import '../../../components/announcement/announcement.dart';
import '../../mine/frontpage/controller/mine_tabconfig_controller.dart';
import '../../user_service.dart';

class MainController extends GetxController {
  static const homeIndex = 0;
  static const animeIndex = 1;
  static const resIndex = 2;
  static const activityIndex = 3;
  static const mineIndex = 5;

  final currentIndex = 0.obs;
  DateTime? lastPressedAt; //上次点击时间

  void changeMainTabIndex(int i) {
    if (i != currentIndex.value) {
      currentIndex.value = i;
    }

    if (i == mineIndex) {
      Get.find<MineTabConfigController>().reloadInfodata();
    }
  }

  @override
  void onInit() {
    showAllEntranceAds();
    Get.find<UserService>().updateAPIAssetsInfo();
    final tab = Get.parameters['tab'] ?? '';
    final index = switch (tab) {
      MainTabNameEnum.home => homeIndex,
      MainTabNameEnum.anime => animeIndex,
      MainTabNameEnum.res => resIndex,
      MainTabNameEnum.activity => activityIndex,
      MainTabNameEnum.mine => mineIndex,
      _ => homeIndex,
    };
    changeMainTabIndex(index);
    super.onInit();
  }
}
