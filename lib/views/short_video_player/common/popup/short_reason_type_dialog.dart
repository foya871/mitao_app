import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../components/popup/dialog/base_confirm_dialog.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/enum.dart';

class ShortReasonTypeDialog<T> extends BaseConfirmDialog {
  final VoidCallback? onTapBuy;

  static bool uniqueOpen = false;

  static String desc(VideoReasonTypeEnum reasonType) => switch (reasonType) {
        VideoReasonTypeValueEnum.NeedPay => '购买后可观看视频',
        _ => '本视频需要开通会员'
      };

  static String? desc2(VideoReasonTypeEnum reasonType) => switch (reasonType) {
        VideoReasonTypeValueEnum.NeedPay => '购买之后即可永久观看',
        _ => '升级至尊会员享受全站无限观影特权'
      };

  static String btnText(VideoReasonTypeEnum reasonType) => switch (reasonType) {
        VideoReasonTypeValueEnum.NeedPay => '立即支付',
        _ => '立即开通'
      };

  static VoidCallback onTap(
    VideoReasonTypeEnum reasonType, {
    required VoidCallback? onTapBuy,
  }) =>
      switch (reasonType) {
        VideoReasonTypeValueEnum.NeedPay => () => onTapBuy?.call(),
        _ => () => Get.toNamed(Routes.vip),
      };

  ShortReasonTypeDialog(VideoReasonTypeEnum reasonType,
      {required this.onTapBuy})
      : super(
          titleText: '温馨提示',
          descText: desc(reasonType),
          desc2Text: desc2(reasonType),
          cancelText: '稍后再说',
          confirmText: btnText(reasonType),
          onConfirm: onTap(reasonType, onTapBuy: onTapBuy),
        );

  Future<T?> showUnique() async {
    if (uniqueOpen) return null;
    uniqueOpen = true;
    try {
      return await show();
    } finally {
      uniqueOpen = false;
    }
  }
}
