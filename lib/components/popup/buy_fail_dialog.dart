/*
 * @Author: wdz
 * @Date: 2025-05-16 21:12:09
 * @LastEditTime: 2025-06-19 21:05:49
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /mitao_app/lib/components/popup/buy_fail_dialog.dart
 */
import 'package:get/get.dart';

import '../../routes/routes.dart';
import '../popup/dialog/base_confirm_dialog.dart';

class BuyFailDialog extends BaseConfirmDialog {
  BuyFailDialog()
      : super(
          titleText: '支付失败',
          descText: '金币余额不足',
          cancelText: '取消',
          confirmText: '立即充值',
          onConfirm: () => Get.toNamed(Routes.recharge),
        );
}
