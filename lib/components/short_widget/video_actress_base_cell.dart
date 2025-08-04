/*
 * @Author: wangdazhuang
 * @Date: 2024-10-11 19:49:16
 * @LastEditTime: 2024-10-24 16:12:49
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/components/short_widget/video_actress_base_cell.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';

import '../../assets/styles.dart';
import '../../model/video_actress_model.dart';
import '../ImageView.dart';

class VideoActressBaseCell extends StatelessWidget {
  final double width;
  final double imageHeight;
  final VideoActressModel model;

  VideoActressBaseCell.small(this.model, {super.key})
      : width = 182.w,
        imageHeight = 104.w;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ImageView(
            src: model.cover,
            width: double.infinity,
            height: imageHeight,
            borderRadius: Styles.borderRadius.m,
          ),
          SizedBox(height: 8.w),
          Text(
            model.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: Styles.fontSize.s,
              fontWeight: FontWeight.w500,
            ),
          )
        ],
      ),
    ).onTap(() {
      Get.toPlayVideo(videoId: model.videoId);
    });
  }
}
