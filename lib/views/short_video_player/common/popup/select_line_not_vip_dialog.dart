import 'package:get/get.dart';
import 'package:mitao_app/routes/routes.dart';

import '../../../../../components/popup/dialog/base_confirm_dialog.dart';

class SelectLineNotVipDialog extends BaseConfirmDialog {
  SelectLineNotVipDialog()
      : super(
          titleText: '温馨提示',
          descText: '您还不是会员不能切换VIP线路',
          cancelText: '取消',
          confirmText: '充值会员',
          onConfirm: () => Get.toNamed(Routes.vip),
        );
}
