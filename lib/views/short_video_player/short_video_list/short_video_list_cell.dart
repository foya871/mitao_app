/*
 * @Author: wangdazhuang
 * @Date: 2024-09-25 22:25:49
 * @LastEditTime: 2024-10-30 15:21:36
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/short_video_player/short_video_list_cell.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/model/video_base_model.dart';
import 'package:mitao_app/utils/color.dart';

import '../../../utils/utils.dart';

class ShortVideoListCell extends StatelessWidget {
  // ignore: unused_field
  final VideoBaseModel _model;
  final double width;
  final double? imageHeight; //默认 273.w
  final VoidCallback? tap;
  final Color? titleColor;
  const ShortVideoListCell({
    super.key,
    required VideoBaseModel model,
    required this.width,
    this.tap,
    this.imageHeight,
    this.titleColor,
  }) : _model = model;

  _buildCover() {
    return Positioned.fill(
        child: ImageView(
      src: _model.hCover,
      width: width,
      height: imageHeight ?? 273.w,
      fit: BoxFit.cover,
      vertical: true,
      borderRadius: Styles.borderRadius.m,
    ));
  }

  _buildInfo() {
    final style = kTextStyle(Colors.white, fontsize: 11.w);
    return Positioned(
      left: 0,
      bottom: 0,
      right: 0,
      height: 28.w,
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
            image: Styles.gradient.gradientImage,
            borderRadius: Styles.borderRadius.mBottomLR),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${Utils.numFmt(_model.fakeWatchNum!)}次',
              style: style,
            ).marginOnly(left: 6.w),
            Text(
              Utils.secondsToTime(_model.playTime!),
              style: style,
            ).marginOnly(right: 6.w)
          ],
        ),
      ),
    );
  }

  _buildName() {
    return SizedBox(
      width: width,
      child: Text(
        _model.title ?? '',
        style: kTextStyle(titleColor ?? COLOR.hexColor("#333"), fontsize: 13.w),
        maxLines: 1,
        textAlign: TextAlign.left,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: imageHeight ?? 273.w,
          width: width,
          child: Stack(
            children: [
              _buildCover(),
              _buildInfo(),
            ],
          ),
        ),
        SizedBox(height: 8.w),
        _buildName(),
      ],
    );
  }
}
