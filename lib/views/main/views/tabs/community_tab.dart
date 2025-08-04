/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:36:29
 * @LastEditTime: 2024-10-22 20:44:22
 * @LastEditors: ziqi jhzq12345678
 * @Description:
 * @FilePath: /mitao_app/lib/src/views/main/views/tabs/community_tab.dart
 */
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/community_classify_model.dart';
import 'package:mitao_app/modules/picture_list/view.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/Info_promotion_list_page.dart';
import 'package:mitao_app/views/engagement/views/engagement_classify_page.dart';
import 'package:mitao_app/views/engagement/views/lou_feng_list_page.dart';
import 'package:mitao_app/views/short_video_player/short_video_list/short_video_list.dart';
import 'package:mitao_app/views/community/views/community_recommend_page.dart';

import '../../../home/followed/followed_page.dart';

class CommunityTab extends StatefulWidget {
  const CommunityTab({super.key});

  @override
  State createState() => _CommunityTabState();
}

class _CommunityTabState extends State<CommunityTab>
    with SingleTickerProviderStateMixin {
  Widget _buildSearch() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 316.w,
          height: 38.w,
          decoration: BoxDecoration(
            color: Styles.color.inputBg,
            borderRadius: Styles.borderRadius.xxl,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '请输入你想搜索的内容',
                style: TextStyle(
                  color: Styles.color.dustGrayText,
                  fontSize: Styles.fontSize.s,
                ),
              ),
              Image.asset(
                'assets/search/ic_search.png',
                width: 18.w,
              ),
            ],
          ).paddingHorizontal(20.w),
        ).onOpaqueTap(() {
          if (_tabs.isNotEmpty) {
            var tabStr = _tabs[_currentTabIndex].name;
            switch (tabStr) {
              case '外围':
                Get.toNamed(Routes.engagement_search);
                break;
              case '楼凤':
                Get.toNamed(Routes.engagement_search);
                break;
              default:
                Get.toNamed(Routes.search, arguments: '4');
                break;
            }
          } else {
            Get.toNamed(Routes.search, arguments: '4');
          }
        }),
        Image.asset('assets/community/icon_home_sign_in.png',
                width: 38.w, height: 38.w)
            .onTap(() => Get.toNamed(Routes.welfare)),
      ],
    );
  }

  Widget _buildTabBar() {
    final tabs = _tabs.map((e) => Tab(text: e.name)).toList();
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
      controller: tabController,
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
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      indicatorPadding: EdgeInsets.only(bottom: 6.w),
      labelColor: indicatorColor,
      indicatorWeight: 1,
      labelPadding: EdgeInsets.only(right: 20.w),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: _tabs.map((v) {
        return initTemplate(v.type ?? 10001, v.id ?? '');
      }).toList(),
    );
  }

  //1-抖音，2-成人资讯，3-写真，4-外围，5-楼凤，10001-推荐
  Widget initTemplate(int type, String classId) {
    if (type == 1) {
      return ShortVideoListPage(classifyId: classId);
    }
    if (type == 2) {
      return InfoPromotionListPage(
        dataType: 1,
        userId: 0,
        classifyId: classId,
      );
    }
    if (type == 3) return const PictureListView();
    if (type == 4) {
      return EngagementClassifyPage(
        classifyId: classId,
      );
    }
    if (type == 5) {
      return LouFengListPage(
        classifyId: classId,
      );
    }
    if (type == 10000) {
      return const FollowedPage();
    }
    return const CommunityRecommendPage();
  }

  final List<CommunityClassifyModel> _tabs = [];
  late TabController tabController;
  int _currentTabIndex = 1; // 用于保存当前选中的 Tab 下标

  Future initData() async {
    final tabs = await httpInstance.get<CommunityClassifyModel>(
        url: 'community/dynamic/classify/list',
        complete: CommunityClassifyModel.fromJson);
    _tabs.add(CommunityClassifyModel.followed());
    _tabs.add(CommunityClassifyModel.recommend());
    if (tabs != null) {
      setState(() {
        _tabs.addAll(tabs);
        tabController = TabController(
            length: _tabs.length, vsync: this, initialIndex: _currentTabIndex);
        tabController.animateTo(_currentTabIndex);
      });
      tabController.addListener(() {
        setState(() {
          _currentTabIndex = tabController.index; // 更新当前选中的下标
        });
      });
    }
  }

  @override
  void initState() {
    initData();
    Get.find<UserService>().getCity();
    Get.find<UserService>().getProvinceCityList();
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildSearch().baseMarginHorizontal.paddingTop(14.w),
        _tabs.isNotEmpty
            ? _buildTabBar().baseMarginLt
            : const SizedBox.shrink(),
        Expanded(
            child: _tabs.isNotEmpty
                ? _buildTabBarView()
                : const SizedBox.shrink()),
      ],
    ));
  }
}
