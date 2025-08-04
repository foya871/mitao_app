/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 09:46:01
 * @LastEditTime: 2024-12-07 10:02:10
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/player/views/player_tab_widget.dart
 */
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/easy_button.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/player/views/av_change_line_pop.dart';
import 'package:mitao_app/views/player/views/comment_list.dart';
import 'package:mitao_app/views/player/views/player_related_videos.dart';
import 'package:mitao_app/views/player/controllers/video_play_controller.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../generate/app_image_path.dart';

class AvplayerTabWidget extends StatelessWidget {
  final VideoPlayController vc;
  const AvplayerTabWidget({super.key, required this.vc});

  _buildTabBoxs(List<String> titles) {
    return Expanded(
      child: TabBarView(
        children: titles
            .map((_) => Container(
                child: _ == "简介"
                    ? PlayerRelatedVideosWidget(vc: vc)
                    : vc.currentVideo.videoId == null
                        ? const SizedBox.shrink()
                        : PlayCommentList(
                            videoId: vc.currentVideo.videoId!,
                            type: CommentTypeEnumValue.player,
                          )))
            .toList(),
      ),
    );
  }

  _buildTabHeaders(List<String> titles) {
    final tabsss = titles.map((e) {
      if (e == '简介') {
        return Tab(text: e);
      }

      ///评论单独处理
      return Row(
        children: [
          Tab(text: e),
          SizedBox(width: 3.w),
          (vc.currentVideo.commentNum ?? 0) > 0
              ? Container(
                  height: 13.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: COLOR.hexColor("#F52443"),
                      borderRadius: BorderRadius.circular(6.5.w)),
                  child: Text(
                    "${vc.currentVideo.commentNum ?? 0}",
                    style: kTextStyle(Colors.white, fontsize: 10.w),
                  ).paddingHorizontal(7.w),
                )
              : const SizedBox.shrink()
        ],
      );
    }).toList();
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TabBar(
          tabs: tabsss,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
          indicator: EasyFixedIndicator(
              borderRadius: Styles.borderRadius.m,
              color: COLOR.hexColor("#DC143C"),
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
        ).paddingLeft(14.w),
        const Expanded(child: SizedBox()),
        EasyButton.child(Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              // vc.currentVideo.cdnRes?.line ?? '切换线路',
              '切换线路',
              style: kTextStyle(
                COLOR.hexColor("#999"),
                fontsize: 13.w,
                weight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 6.w),
            Image.asset(
              AppImagePath.player_line,
              width: 11.w,
              height: 11.w,
            )
          ],
        )).marginRight(12.w).onOpaqueTap(() {
          Get.bottomSheet(const AvChangeLinePop());
        })
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // final videoH = 1 / VideoPlayController.aspRatio * Get.width;
    final titles = ["简介", "评价"];
    return Expanded(
      child: DefaultTabController(
        length: titles.length,
        child: Column(
          children: [
            _buildTabHeaders(titles),
            _buildTabBoxs(titles),
          ],
        ),
      ),
    );
  }
}
