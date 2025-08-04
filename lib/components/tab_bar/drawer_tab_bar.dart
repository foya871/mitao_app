import 'package:flutter/material.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mitao_app/utils/extension.dart';

class DrawerTabBar extends StatelessWidget {
  final List<String> tabStrings;
  final TabController? tabController;
  final VoidCallback onTap;

  const DrawerTabBar(this.tabStrings,
      {super.key, this.tabController, required this.onTap});

  Widget _buildTabBar() {
    final tabs = tabStrings.map((e) => Tab(text: e)).toList();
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
      indicatorPadding: EdgeInsets.only(bottom: 6.w),
      labelColor: indicatorColor,
      indicatorWeight: 1,
      labelPadding: EdgeInsets.only(right: 20.w),
    );
  }

  Widget _buildNavigator() {
    return Image.asset(
      Assets.homeTabBarDrawer,
      width: 17.w,
      height: 17.w,
    ).onTap(onTap);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 345.w, child: _buildTabBar()),
        SizedBox(width: 5.w),
        _buildNavigator(),
      ],
    );
  }
}
