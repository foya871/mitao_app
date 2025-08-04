/*
 * @Author: wangdazhuang
 * @Date: 2024-10-12 10:00:04
 * @LastEditTime: 2024-11-03 11:48:03
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/modules/sign_in/controller.dart
 */
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/model/sign_in_info_model/sign_in_info_model.dart';
import 'package:mitao_app/repositories/sign_in.dart';

class SignInController extends GetxController {
  bool _isSignInIng = false;

  SignInInfoModel signInInfo = SignInInfoModel();
  bool todaySignIned = false;

  Future<void> initSignInInfo() async {
    signInInfo = await SiginInRepositoryImpl().fetchUserSignInInfo();

    if (signInInfo.weekSignInLogs == null) {
      todaySignIned = false;
    }
    if (signInInfo.weekSignInLogs!.isEmpty) {
      todaySignIned = false;
    }

    final exsit = signInInfo.weekSignInLogs!.every((e) => e.today != null);
    if (!exsit) {
      todaySignIned = false;
    }
    var today = signInInfo.weekSignInLogs!.firstWhereOrNull(
      (log) => log.today == true,
    );
    if (today == null) {
      todaySignIned = false;
    } else {
      todaySignIned = today.status == 1;
    }
    update();
  }

  Future<void> sigin() async {
    if (_isSignInIng) {
      return;
    }
    if (todaySignIned) {
      EasyToast.show("今天已经签到成功啦~");
      return;
    }
    _isSignInIng = true;
    SmartDialog.showLoading(
      msg: '今日签到...',
      clickMaskDismiss: false,
      usePenetrate: false,
      displayTime: null,
    );
    await SiginInRepositoryImpl().fetchSignin();
    SmartDialog.dismiss();
    _isSignInIng = false;
    EasyToast.show("签到成功");
    initSignInInfo();
  }
}
