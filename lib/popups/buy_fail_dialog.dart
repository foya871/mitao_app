import '../components/popup/dialog/base_confirm_dialog.dart';
import '../routes/routes.dart';
import 'package:get/get.dart';

class BuyFailDialog extends BaseConfirmDialog {
  BuyFailDialog.toRecharge({String? desc})
      : super(
          titleText: '温馨提示',
          descText: desc ?? '金币余额不足，请充值',
          cancelText: '取消',
          confirmText: '充值',
          onConfirm: () => Get.toNamed(Routes.recharge),
          autoBackOnCancel: true,
          autoBackOnConfirm: true,
        );
}
