import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/profit/dynamic/profit_dynamic.dart';
import 'package:mitao_app/views/mine/profit/profit_spread.dart';

import '../../../assets/styles.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';

class ProfitMain extends StatelessWidget {
  const ProfitMain({super.key});

  _buildHeader(List<String> titles) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.arrow_back_ios,
          size: 22.w,
          color: COLOR.color_666666,
        ).onTap(_back),
        TabBar(
          tabs: titles.map((e) => Tab(text: e)).toList(),
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
          indicator: EasyFixedIndicator(
              borderRadius: Styles.borderRadius.m,
              color: COLOR.hexColor("#DD001B"),
              width: 10.w,
              height: 3.w),
          labelStyle: TextStyle(
              color: COLOR.hexColor("#333"),
              fontSize: 16.w,
              fontWeight: FontWeight.bold),
          unselectedLabelStyle:
              TextStyle(color: COLOR.hexColor("#666"), fontSize: 16.w),
          indicatorPadding: EdgeInsets.only(bottom: 8.w),
          dividerColor: Colors.white,
        ),
        SizedBox(width: 15.w),
      ],
    ).marginHorizontal(12.w);
  }

  _back() {
    Get.back();
  }

  _buildLine() {
    return Container(
      height: 1.w,
      width: double.infinity,
      color: COLOR.hexColor("#F0F0F0"),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titles = ["推广收益", "帖子收益"];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: DefaultTabController(
          length: titles.length,
          child: Column(
            children: [
              _buildHeader(titles),
              _buildLine(),
              Expanded(
                  child: TabBarView(
                      children: titles.map((e) {
                if (e == '帖子收益') {
                  return const ProfitDynamic();
                }
                return const ProfitSpread();
              }).toList())),
            ],
          ),
        ),
      ),
    );
  }
}
