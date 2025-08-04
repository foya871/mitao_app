import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/user/user_info_model.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/save_account_dialog.dart';

import '../../../../components/easy_toast.dart';
import '../../../storage_service.dart';
import '../../../user_service.dart';
import '../../../../utils/loading_dialog.dart';

class LoginRegisterController extends GetxController {
  final storageService = Get.find<StorageService>();
  final us = Get.find<UserService>();

  Future postLogin(String account, String password) async {
    showCustomDialog(Get.context!, "登录中,请稍候..");
    try {
      final u = await httpInstance.post(
          url: 'user/account/login',
          body: {
            'account': account.trim(),
            'password': password.trim(),
          },
          complete: UserInfo.fromJson);
      if (u is UserInfo) {
        EasyToast.show("登录成功");
        storageService.setToken(u.token!);
        // us.updateAPIUserInfo();
      }
      Get.back();
    } catch (_) {}
    closeDialog(Get.context!);
  }

  Future postRegister(String account, String pwd) async {
    showCustomDialog(Get.context!, "注册中,请稍候..");
    try {
      final resp = await httpInstance.post(
          url: 'user/register',
          body: {
            "account": account.trim(),
            "password": pwd.trim(),
          },
          complete: UserInfo.fromJson);
      if (resp is UserInfo) {
        storageService.setToken(resp.token!);
        EasyToast.show("注册成功");
        closeDialog(Get.context!);
        saveAccountDialog(Get.context!, account, pwd);
      }
    } catch (_) {
      closeDialog(Get.context!);
    }
  }
}
