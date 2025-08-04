/*
 * @Author: wangdazhuang
 * @Date: 2024-11-29 09:03:14
 * @LastEditTime: 2024-11-29 15:32:41
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/douyin/views/dou_yin_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/routes/routes.dart';

import '../../../assets/assets.dart';
import '../../../components/app_bar/extend_transparent_app_bar.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../controllers/dou_yin_page_controller.dart';
import 'tabs/dou_yin_tab_discover.dart';
import 'tabs/dou_yin_tab_recommend.dart';

class DouYinPage extends GetView<DouYinPageController> {
  const DouYinPage({super.key});

  AppBar _buildAppBar() {
    return ExtendTransparentAppBar(
      backColor: COLOR.white,
      centerTitle: true,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            Assets.iconSearch,
            width: 20.w,
            height: 20.w,
          ).onTap(() => Get.toNamed(Routes.search, arguments: '1')),
          SizedBox(width: 110.w, child: _buildTabBar()),
          Row(
            children: [
              Image.asset(Assets.iconPlusWhite, width: 18.5.w, height: 18.5.w),
              SizedBox(width: 4.w),
              Text(
                '创作',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12.w,
                ),
              )
            ],
          ).onTap(() => Get.toNamed(Routes.addlitevideos))
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: controller.tabController,
      tabs: DouYinPageController.tabs.map((e) => Tab(text: e)).toList(),
      indicator: EasyFixedIndicator(
        width: 26.w,
        height: 3.w,
        color: COLOR.white,
      ),
      dividerColor: Colors.transparent,
      dividerHeight: 0,
      indicatorPadding: EdgeInsets.only(bottom: 5.w),
      labelStyle: TextStyle(
          color: COLOR.white, fontSize: 18.w, fontWeight: FontWeight.bold),
      unselectedLabelStyle:
          TextStyle(color: COLOR.white.withOpacity(0.7), fontSize: 18.w),
      labelPadding: EdgeInsets.zero,
    );
  }

  Widget _buildTabBarView({required double topHeight}) {
    return TabBarView(
      controller: controller.tabController,
      children: [
        DouYinTabDiscover(topHeight: topHeight).keepAlive,
        const DouYinTabRecommend().keepAlive,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final appBar = _buildAppBar();
    final topHeight =
        ScreenUtil().statusBarHeight + appBar.preferredSize.height;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: appBar,
      body: _buildTabBarView(topHeight: topHeight),
    );
  }
}
