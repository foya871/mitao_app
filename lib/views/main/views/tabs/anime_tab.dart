/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 21:37:41
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-22 20:19:39
 * @FilePath: /mitao_app/lib/src/views/main/views/tabs/home_tab.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/short_widget/search_entry_cell.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/model/classify/classify_models.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/app_service.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/home/common/home_tab/home_tab_factory.dart';
import 'package:mitao_app/views/main/controllers/anime_tab_controller.dart';

class AnimeTab extends GetView<AnimeTabController> {
  const AnimeTab({super.key});

  Widget _buildTabBar(List<ClassifyModel> animeTabs) {
    final tabs = animeTabs.map((e) => Tab(text: e.classifyTitle)).toList();
    final indicatorColor = Styles.color.primary;
    final fontSize = Styles.fontSize.lm;
    final unselectedColor = Styles.color.primaryText;
    final selectedStyle = TextStyle(
      color: indicatorColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return TabBar(
      controller: controller.tabController,
      tabAlignment: TabAlignment.start,
      tabs: tabs,
      labelStyle: selectedStyle,
      unselectedLabelStyle: unselectedStyle,
      isScrollable: true,
      dividerHeight: 0,
      indicator: EasyFixedIndicator(
        color: indicatorColor,
        width: 10.w,
        height: 3.w,
      ),
      indicatorPadding: EdgeInsets.only(bottom: 6.w),
      labelColor: indicatorColor,
      indicatorWeight: 1,
      labelPadding: EdgeInsets.only(right: 20.w),
    );
  }

  Widget _buildSearch() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 316.w,
          child: const SearchEntryCell(
            searchType: 2,
          ),
        ),
        Image.asset(Assets.animePreCalender, width: 38.w, height: 38.w)
            .onTap(() => Get.toNamed(Routes.episode)),
      ],
    );
  }

  Widget _buildTabBarView(List<ClassifyModel> animeTabs) {
    final views = animeTabs
        .map((e) => HomeTabFactory.create(e.classifyId, e.type).keepAlive)
        .toList();
    return TabBarView(controller: controller.tabController, children: views);
  }

  @override
  Widget build(BuildContext context) {
    final appService = Get.find<AppService>();
    final bgColor = Styles.color.bgColor;
    final animeTabs = appService.animeTabs;
    return SafeArea(
      child: Container(
        color: bgColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearch().baseMarginHorizontal.paddingTop(9.w),
            _buildTabBar(animeTabs).baseMarginLt,
            Expanded(child: _buildTabBarView(animeTabs))
          ],
        ).baseMarginT,
      ),
    );
  }
}
