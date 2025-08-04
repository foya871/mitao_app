import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/video_base_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/utils.dart';

import '../../../../assets/styles.dart';

/// 我的发布：帖子
class ItemVideoLongView extends StatelessWidget {
  final VideoBaseModel? model;

  ItemVideoLongView({this.model, super.key});

  @override
  Widget build(BuildContext context) {
    var imagePath = "";
    var imagePaths = model?.coverImg;
    if (imagePaths != null && imagePaths.isNotEmpty) {
      imagePath = imagePaths.first;
    } else {
      imagePaths = model?.verticalImg;
      if (imagePaths != null && imagePaths.isNotEmpty) {
        imagePath = imagePaths.first;
      }
    }
    return Container(
      height: 104.h,
      margin: EdgeInsets.only(top: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 104.h,
            margin: EdgeInsets.only(right: 6.w),
            child: Stack(
              children: [
                ImageView(
                  src: imagePath,
                  width: 182.w,
                  height: 104.h,
                  fit: BoxFit.cover,
                  borderRadius: Styles.borderRadius.m,
                ),
                Visibility(
                  visible: (model?.price ?? 0) > 0,
                  child: Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      height: 18.h,
                      width: 40.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: COLOR.color_F52443,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(9.w),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/mine/icon_gold.png',
                            width: 13.w,
                            height: 13.w,
                          ),
                          SizedBox(width: 5.w),
                          TextView(
                            text: "${(model?.price)?.toInt()}",
                            fontSize: 10.sp,
                            color: COLOR.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    alignment: Alignment.bottomRight,
                    margin: EdgeInsets.only(right: 5.w, bottom: 5.h),
                    child: TextView(
                      text: "${Utils.convertSeconds(model?.fakeWatchNum ?? 0)}",
                      fontSize: 10.sp,
                      color: COLOR.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 5.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextView(
                      text: model?.title ?? "",
                      maxLines: 4,
                      fontSize: 12.sp,
                      color: COLOR.color_333333,
                    ),
                  ),
                  Container(
                    child: Row(
                      children: [
                        TextView(
                          text:
                              "${Utils.numFmtCh(model?.fakeWatchNum ?? 0)}次播放",
                          fontSize: 9.sp,
                          color: COLOR.color_A4A4B2,
                          textAlign: TextAlign.start,
                        ),
                        SizedBox(width: 5.w),
                        TextView(
                          text: "${Utils.dateFmt(model?.createdAt ?? "")} 发布",
                          fontSize: 9.sp,
                          color: COLOR.color_A4A4B2,
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
