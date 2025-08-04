/*
 * @Author: wangdazhuang
 * @Date: 2024-11-29 21:38:30
 * @LastEditTime: 2025-01-14 14:57:30
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/main/views/tabs/home_tab.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/circle_image.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';
import 'package:mitao_app/views/home/common/base/home_search_cell.dart';
import 'package:mitao_app/views/home/followed/followed_page.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../components/tab_bar/drawer_tab_bar.dart';
import '../../../../components/tab_bar/tab_bar_drawer.dart';
import '../../../../model/classify/classify_models.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/extension.dart';
import '../../../app_service.dart';
import '../../../home/common/home_tab/home_tab_factory.dart';
import '../../controllers/home_tab_controller.dart';

class HomeTab extends GetView<HomeTabController> {
  const HomeTab({super.key});

  Widget _buildTabBarView(List<ClassifyModel> homeTabs) {
    final views = homeTabs
        .map((e) => HomeTabFactory.create(e.classifyId, e.type).keepAlive)
        .toList();
    return TabBarView(
        controller: controller.tabController,
        children: [...views]);
  }

  Widget buildAd() {
    final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);
    return ad != null
        ? controller.adshow.value
            ? Stack(
                children: [
                  Container(
                    width: 90.w,
                    padding: EdgeInsets.only(
                        bottom: controller.isFabVisible.value ? 20.w : 80.w,
                        top: 12.w,
                        right: 10.w),
                    child: ImageView(
                      src: ad.adImage ?? '',
                    ),
                  ).onOpaqueTap(() {
                    kAdjump(ad.adJump, ad.adId ?? 0);
                  }),
                  Positioned(
                      right: 0,
                      top: 0,
                      child: Icon(
                        Icons.highlight_off,
                        color: Colors.white,
                        size: 25.w,
                      ).onOpaqueTap(() {
                        controller.closeAd();
                      }))
                ],
              )
            : const SizedBox.shrink()
        : const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final appService = Get.find<AppService>();
    final bgColor = Styles.color.bgColor;
    final homeTabs = appService.homeTabs;
    final tabs = [...homeTabs.map((e) => e.classifyTitle)];

    return Scaffold(
      key: controller.scaffoldKey,
      drawer: TabBarDrawer(
        tabs,
        selectedIndexGetter: () => controller.tabController.index,
        onTap: (i) {
          controller.tabController.index = i;
          controller.scaffoldKey.currentState?.closeDrawer();
        },
      ),
      floatingActionButton: Obx(() {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildAd(),
            controller.isFabVisible.value
                ? CircleImage.asset(Assets.homeDouYinEntry,
                    size: 60.w, onTap: () => Get.toNamed(Routes.douYin))
                : const SizedBox.shrink()
          ],
        );
      }),
      body: SafeArea(
        child: NotificationListener<UserScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.axis == Axis.vertical) {
              controller.isFabVisible.value =
                  notification.direction == ScrollDirection.idle;
            }
            return true;
          },
          child: Container(
            color: bgColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 14.w),
                const HomeSearchCell().baseMarginHorizontal,
                SizedBox(height: 3.w),
                DrawerTabBar(
                  tabs,
                  tabController: controller.tabController,
                  onTap: () {
                    controller.scaffoldKey.currentState?.openDrawer();
                  },
                ).baseMarginHorizontal,
                SizedBox(height: 3.w),
                Expanded(child: _buildTabBarView(homeTabs))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
