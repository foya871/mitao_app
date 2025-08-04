/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 19:10:31
 * @LastEditTime: 2024-10-17 16:27:14
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/player/views/permission_top_right_tip.dart
 */
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../routes/routes.dart';

class PermissionTopRightTip extends StatelessWidget {
  final VideoPlayController vc;
  const PermissionTopRightTip({super.key, required this.vc});

  _tap() {
    final pay = vc.currentVideo.reasonType == VideoReasonTypeValueEnum.NeedPay;
    if (pay) {
      vc.buyAction();
      return;
    }
    Get.toNamed(Routes.vip);
  }

  _decoration() {
    return BoxDecoration(
        color: const Color.fromRGBO(0, 0, 0, 0.6),
        borderRadius: BorderRadius.circular(14.w));
  }

  @override
  Widget build(BuildContext context) {
    if (vc.currentVideo.videoId == null || vc.currentVideo.videoId == 0) {
      return const SizedBox.shrink();
    }

    if (vc.currentVideo.canWatch == true) {
      return const SizedBox.shrink();
    }
    return Positioned(
      right: 8.w,
      top: 16.w,
      child: Container(
        height: 27.w,
        decoration: _decoration(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
                vc.currentVideo.reasonType! == VideoReasonTypeValueEnum.NeedPay
                    ? '金币解锁'
                    : '开通会员',
                style: kTextStyle(COLOR.hexColor("#FFD78A"), fontsize: 12.w)),
            Text(" 观看完整内容",
                style: kTextStyle(COLOR.hexColor("#fff"), fontsize: 12.w))
          ],
        ).paddingHorizontal(12.w),
      ).onOpaqueTap(_tap),
    );
  }
}
