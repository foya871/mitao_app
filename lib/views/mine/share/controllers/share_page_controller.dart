import 'package:flutter/cupertino.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/mine/share_link_model.dart';
import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';
import '../../../../http/service/api_service.dart';
import '../../../../utils/loading_dialog.dart';

class SharePageController extends GetxController {
  var inviteUserNum = 0.obs;
  var inviteCode = ''.obs;
  var url = ''.obs;
  final node = FocusNode();

  final List<String> imgList = [
    'assets/mine/img_share_item_one.png',
    'assets/mine/img_share_item_two.png',
    'assets/mine/img_share_item_three.png',
    'assets/mine/img_share_item_four.png'
  ];

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _getSharedLink();
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result is ShareRespModel) {
        inviteUserNum.value = result.inviteUserNum ?? 0;
        inviteCode.value = result.inviteCode ?? '';
        url.value = result.url ?? '';
      }
    } catch (e) {
      return null;
    }
  }

  Future<void> postInviteCode(String inviteCode) async {
    showCustomDialog(Get.context!, "提交中,请稍候..");
    try {
      if (inviteCode.isNotEmpty) {
        await httpInstance.post(url: 'user/bind/inviteCode', body: {
          'inviteCode': inviteCode,
        });
      }
      EasyToast.show('绑定成功');
      Get.back();
    } catch (_) {}
    closeDialog(Get.context!);
  }

  String getMainDomainFromUrl() {
    Uri uri = Uri.parse(url.value);
    if (url.value.isEmpty) return '';
    return uri.host.split('.').length > 2 ? '${uri.authority}' : uri.host;
  }
}
