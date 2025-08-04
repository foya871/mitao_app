/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 16:25:58
 * @LastEditTime: 2025-01-14 14:39:59
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/main/views/main_page.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/navigation_bar/easy_bottom_navigation_bar.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:mitao_app/views/main/controllers/main_controller.dart';
import 'package:mitao_app/views/main/views/tabs/anime_tab.dart';
import 'package:mitao_app/views/main/views/tabs/community_tab.dart';
import 'package:mitao_app/views/main/views/tabs/home_tab.dart';
import 'package:mitao_app/views/main/views/tabs/mine_tab.dart';
import 'package:mitao_app/views/main/views/tabs/race_tab.dart';
import 'package:mitao_app/views/user_service.dart';

import '../../../model/user/user_info_model.dart';
import 'tabs/apps_tab.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem(
      {required String label,
      required String icon,
      required String activeIcon}) {
    return BottomNavigationBarItem(
      label: label,
      icon: ImageView(
        src: icon,
        width: 26.w,
        height: 26.w,
        borderRadius: BorderRadius.circular(label == '我的' ? 13.w : 0),
      ),
      activeIcon: ImageView(
          src: activeIcon,
          width: 26.w,
          height: 26.w,
          borderRadius: BorderRadius.circular(label == '我的' ? 13.w : 0)),
    );
  }

  Widget initTabbar() {
    final homeContoller = Get.find<MainController>();
    UserInfo userInfo = Get.find<UserService>().user;
    return EasyBottomNavigationBar.common(
      currentIndex: homeContoller.currentIndex.value,
      onTap: homeContoller.changeMainTabIndex,
      items: [
        _buildBarItem(
          label: '应用',
          icon: AppImagePath.tabbar_ic_app_0,
          activeIcon: AppImagePath.tabbar_ic_app_1,
        ),
        _buildBarItem(
          label: '视频',
          icon: AppImagePath.tabbar_ic_video_0,
          activeIcon: AppImagePath.tabbar_ic_video_1,
        ),
        _buildBarItem(
          label: '动漫',
          icon: AppImagePath.tabbar_ic_anime_0,
          activeIcon: AppImagePath.tabbar_ic_anime_1,
        ),
        _buildBarItem(
          label: 'H漫畫',
          icon: AppImagePath.tabbar_ic_comic_0,
          activeIcon: AppImagePath.tabbar_ic_comic_1,
        ),
        _buildBarItem(
          label: '社区',
          icon: AppImagePath.tabbar_ic_comm_0,
          activeIcon: AppImagePath.tabbar_ic_comm_1,
        ),
        _buildBarItem(
          label: '我的',
          icon: (userInfo.logo?.isNotEmpty == true)
              ? userInfo.logo ?? ""
              : AppImagePath.icon_avatar,
          activeIcon: (userInfo.logo?.isNotEmpty == true)
              ? userInfo.logo ?? ""
              : AppImagePath.icon_avatar,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeContoller = Get.find<MainController>();
    return PopScope(
      canPop: kIsWeb,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        // 系统级别导航栈 退出程序
        closeOnConfirm() ? SystemNavigator.pop() : null;
      },
      child: SafeArea(
        top: false,
        bottom: kIsWeb ? true : false,
        child: Scaffold(
          body: Obx(() => LazyLoadIndexedStack(
                index: homeContoller.currentIndex.value,
                preloadIndexes: const [0],
                children: [
                  const AppsTab(),
                  const HomeTab(),
                  const AnimeTab(),
                  const RaceTab(),
                  const CommunityTab(),
                  MineTab(),
                ],
              )),
          bottomNavigationBar: Obx(
            () => kIsWeb
                ? Container(
                    color: Styles.color.lightBgColor,
                    padding: const EdgeInsets.only(bottom: 25),
                    child: initTabbar())
                : initTabbar(),
          ),
        ),
      ),
    );
  }

  // 返回键退出
  bool closeOnConfirm() {
    final controller = Get.find<MainController>();
    DateTime now = DateTime.now();
    // 物理键，两次间隔大于2秒, 退出请求无效
    if (controller.lastPressedAt == null ||
        now.difference(controller.lastPressedAt!) >
            const Duration(seconds: 2)) {
      controller.lastPressedAt = now;
      EasyToast.show('再次返回即可退出');
      return false;
    }
    // 退出请求有效
    controller.lastPressedAt = null;
    return true;
  }
}
