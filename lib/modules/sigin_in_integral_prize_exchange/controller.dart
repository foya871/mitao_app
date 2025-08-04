import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/model/sign_in_prize_model/sign_in_prize_model.dart';
import 'package:mitao_app/modules/sign_in/controller.dart';
import 'package:mitao_app/repositories/sign_in.dart';

class SignInIntegralPrizeExchangeController extends GetxController {
  // 获取 SignInController 实例
  final SignInController signInController = Get.find<SignInController>();

  List<SignInPrizeModel> prizeList = [];

  bool _isExchangeIng = false;

  void exChangePrize(SignInPrizeModel prize) async {
    if (_isExchangeIng) {
      return;
    }

    if ((signInController.signInInfo.integral ?? 0) < prize.needIntegral!) {
      SmartDialog.showToast("您的签到积分不足~", alignment: Alignment.center);
      return;
    }

    _isExchangeIng = true;

    SmartDialog.showLoading(
      msg: '签到积分奖品兑换...',
      clickMaskDismiss: false,
      usePenetrate: false,
      displayTime: null,
    );

    await SiginInRepositoryImpl().fetchExchangeSigninPrize(prize.prizeId!);

    SmartDialog.dismiss();
    _isExchangeIng = false;
    EasyToast.show("兑换成功");
  }

  void initPrizeList() async {
    prizeList = await SiginInRepositoryImpl().fetchSigninPrizeList(1);
    update();
  }
}
