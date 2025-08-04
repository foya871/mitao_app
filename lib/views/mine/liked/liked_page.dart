import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/mine/liked/liked_controller.dart';
import 'package:mitao_app/views/mine/liked/views/liked_community_page.dart';
import 'package:mitao_app/views/mine/liked/views/liked_video_page.dart';

import '../../../components/tab_bar_indicator/tab_indicator.dart';

class LikedPage extends GetView<LikedController> {
  const LikedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: COLOR.color_FEFEFE,
          title: const TextView(text: "我赞过的"),
          bottom: PreferredSize(
            preferredSize: Size.zero,
            child: Divider(
              color: COLOR.color_F0F0F0,
              height: 1.w,
            ),
          ),
        ),
        backgroundColor: COLOR.color_FEFEFE,
        body: _buildContentView(context));
  }

  Widget _buildContentView(BuildContext context) {
    return DefaultTabController(
      length: controller.tabs.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          TabBar(
            tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
            dividerHeight: 0,
            labelStyle: TextStyle(
              color: COLOR.hexColor("#D8201D"),
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
            ),
            unselectedLabelStyle: TextStyle(
              color: COLOR.hexColor("#666666"),
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
            ),
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicator: TabIndicator(
              borderSide:
                  BorderSide(width: 3.w, color: COLOR.hexColor("#DD001B")),
              indicatorBottom: 10.w,
              indicatorWidth: 10.w,
            ),
          ),
          Expanded(
            child: TabBarView(
              children: controller.tabs.map((_) {
                if (_ == "视频") {
                  return const LikedVideoPage();
                }
                if (_ == '社区') {
                  return const LikedCommunityPage();
                }
                return const SizedBox.shrink();
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
