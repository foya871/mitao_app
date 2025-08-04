/*
 * @Author: wangdazhuang
 * @Date: 2024-10-11 09:21:13
 * @LastEditTime: 2024-10-11 11:41:07
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/player/views/av_change_line_pop.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/grid_view/heighted_grid_view.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/player/controllers/video_play_controller.dart';

class AvChangeLinePop extends StatelessWidget {
  const AvChangeLinePop({super.key});

  _buildTitle() {
    return Text(
      '选择播放线路',
      textAlign: TextAlign.center,
      style: kTextStyle(
        COLOR.hexColor("#333"),
        fontsize: 16.w,
      ),
    ).paddingOnly(top: 18.w).sliverBox;
  }

  _buildLine() {
    return Container(
      height: 1.w,
      width: double.infinity,
      color: COLOR.hexColor("#F0F0F0"),
    ).marginOnly(top: 18.w).sliverBox;
  }

  _buildLineList(VideoPlayController vc) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.w),
      sliver: HeightedGridView.sliver(
        rowMainAxisAlignment: MainAxisAlignment.start,
        rowCrossAxisAlignment: CrossAxisAlignment.start,
        crossAxisCount: 3,
        columnSpacing: 12.w,
        rowSepratorBuilder: (context, index) {
          return SizedBox(height: 12.w);
        },
        itemCount: vc.lines.length,
        itemBuilder: (context, index) {
          final item = vc.lines[index];
          final isSelected = item.id != null &&
              vc.currentVideo.cdnRes != null &&
              vc.currentVideo.cdnRes!.id!.isNotEmpty &&
              item.id! == vc.currentVideo.cdnRes!.id!;
          return Container(
            width: 112.w,
            height: 43.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: isSelected
                    ? COLOR.hexColor("#D8201D")
                    : COLOR.hexColor("#E5E5E5"),
                borderRadius: BorderRadius.circular(6.w)),
            child: Text(
              item.line!,
              overflow: TextOverflow.ellipsis,
              style: kTextStyle(
                isSelected ? Colors.white : COLOR.hexColor("#333"),
                fontsize: 13.w,
              ),
            ),
          ).onOpaqueTap(() {
            if (isSelected) {
              return;
            }
            vc.changeLine(item);
            SmartDialog.showToast("切换成功!", alignment: Alignment.center);
            Get.back();
          });
        },
      ),
    );
  }

  _buildx() {
    return Positioned(
      right: 15.w,
      top: 15.w,
      child: Icon(
        Icons.cancel,
        size: 20.w,
        color: COLOR.hexColor("#666"),
      ).onTap(() {
        Get.back();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VideoPlayController>(
      builder: (controller) {
        return Container(
          width: Get.width,
          height: 220.w,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.w), color: Colors.white),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomScrollView(
                  slivers: [
                    _buildTitle(),
                    _buildLine(),
                    _buildLineList(controller),
                  ],
                ),
              ),
              _buildx(),
            ],
          ),
        );
      },
    );
  }
}
