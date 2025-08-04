/*
 * @Author: wangdazhuang
 * @Date: 2024-09-15 21:14:55
 * @LastEditTime: 2024-12-18 11:24:01
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/mine/recharge/controllers/recharge_page_controller.dart
 */
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/pay/recharge_request_model.dart';
import 'package:mitao_app/model/mine/vip_container_model.dart';
import 'package:mitao_app/model/mine/vip_gold_model.dart';
import 'package:mitao_app/model/pay/recharge_pay_type_model.dart';
import 'package:mitao_app/popups/select_pay_type_bottom_sheet.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/storage_service.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:universal_html/html.dart' show window;

class RechargePageController extends GetxController {
  final us = Get.find<UserService>();
  final storageService = Get.find<StorageService>();
  var vipGold = VipGoldModel.fromJson({});
  var goldVipList = <VipGoldModel>[];
  var vipRechargePayTypeList = <RechargePayTypeModel>[];
  var bala = 0.0; //余额
  var gold = 0.0;
  var price = 0.0;
  var payUrl = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _getAssetsInfo();
    _getVipCardList();
  }

  get user => us.user;

  Future _getUserInfo() async {
    await us.updateAPIUserInfo();
  }

  get assets => us.assets;

  Future _getAssetsInfo() async {
    await us.updateAPIAssetsInfo();
    bala = assets.bala!;
    gold = us.assets.gold!;
    update();
  }

  Future _getVipCardList() async {
    try {
      final result = await httpInstance.get<VipContainerModel>(
          url: 'user/vip/card/list', complete: VipContainerModel.fromJson);
      if (result is VipContainerModel) {
        goldVipList = result.goldVipList ?? [];
        if (goldVipList.isNotEmpty) {
          for (var i = 0; i < goldVipList.length; i++) {
            goldVipList[i].types?.add(RechargePayTypeModel.balance());
          }
          goldVipList[0].isSelected = true;
          price = goldVipList[0].price!;
          vipGold = goldVipList[0];
          vipRechargePayTypeList = goldVipList[0].types ?? [];
        }
        update();
      }
    } catch (_) {}
  }

  void onGoldCardItem(int index) async {
    if (goldVipList.isNotEmpty) {
      for (var i = 0; i < goldVipList.length; i++) {
        goldVipList[i].isSelected = false;
      }
      goldVipList[index].isSelected = true;
      vipGold = goldVipList[index];
      vipRechargePayTypeList = goldVipList[index].types ?? [];
      price = goldVipList[index].price!;
      update();
    }
  }

  void onSubmitGold() => DefaultSelectPayTypeBottomSheet(
        amount: price.toString(),
        payTypes: vipRechargePayTypeList,
        onPay: (selected) async {
          if (selected.isBalance && bala < price) {
            EasyToast.show('余额不足');
            return true;
          }
          var newWindow;
          if (kIsWeb && !selected.isBalance) {
            newWindow = window.open('', '_blank');
          }
          final result = await FutureLoadingDialog(
            Api.getRechargeUrl(
              RechargeRequestModel.gold(
                money: vipGold.price.toString(),
                payType: selected,
                goldId: vipGold.goldId!,
              ),
            ),
          ).show();
          if (result == null) {
            if (selected.isBalance) {
              EasyToast.show('购买成功');
              _getUserInfo();
              _getAssetsInfo();
              return true;
            }
            return true;
          }
          Get.toNamed(Routes.rechargehint);
          payUrl.value = result.url;
          if (kIsWeb && !selected.isBalance) {
            newWindow.location.href = result.url;
          } else {
            jumpExternalAddress(payUrl.value, null);
          }
          return true;
        },
      ).show();
}
