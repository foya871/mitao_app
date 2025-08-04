/*
 * @Author: wangdazhuang
 * @Date: 2024-10-18 20:41:55
 * @LastEditTime: 2024-10-24 20:02:06
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/novel/common/view/novel_item_view.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';

class NovelItemView extends StatelessWidget {
  String? novelName;
  String? coverImage;

  NovelItemView({
    this.novelName,
    this.coverImage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 187.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: Styles.borderRadius.m),
            child: ImageView(
              src: coverImage ?? Assets.placeholer,
              height: 162.h,
              width: 119.w,
              vertical: true,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 8.h),
            child: TextView(
              text: novelName ?? "小说名字",
              fontSize: 12.w,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
