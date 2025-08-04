import 'package:flutter/foundation.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/mine/ann_vip_model.dart';
import 'package:mitao_app/model/mine/points_redemption_model.dart';
import 'package:mitao_app/model/mine/vip_card_type_model.dart';
import 'package:mitao_app/model/pay/recharge_request_model.dart';
import 'package:mitao_app/model/mine/vip_card_model.dart';
import 'package:mitao_app/model/mine/vip_container_model.dart';
import 'package:mitao_app/model/pay/recharge_pay_type_model.dart';
import 'package:mitao_app/model/user/user_info_model.dart';
import 'package:mitao_app/views/storage_service.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/views/mine/recharge/views/recharge_hint_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:universal_html/html.dart' show window;

import '../views/select_vip_pay_type_bottom_sheet.dart';
import '../../../../utils/loading_dialog.dart';

class VipPageController extends GetxController {
  final us = Get.find<UserService>();
  final storageService = Get.find<StorageService>();
  var vipCardTypeList = <VipCardTypeModel>[].obs;
  var vipRechargePayTypeList = <RechargePayTypeModel>[].obs;
  var logo = ''.obs;
  var nickName = ''.obs;
  var vipType = 0.obs;
  var cardName = ''.obs;
  var expiredTime = 0.obs;
  var bala = 0.0.obs; //余额
  var gold = 0.0.obs; //金币
  var payUrl = ''.obs;
  var annVip = AnnVipModel.fromJson({}).obs;
  var imageSource = '';
  var exchangeIntegral = PointsRedemptionModel.fromJson({});

  final List<String> imgList = [
    'assets/mine/bg_vip_car_type_4.png',
    'assets/mine/bg_vip_car_type_8.png',
  ];

  @override
  void onInit() {
    super.onInit();
    _getUserInfo();
    _getAssetsInfo();
    _getVipCardList();
    _getAnnVip();
    _getUserExchangeIntegral();
  }

  UserInfo get user => us.user;

  Future _getUserInfo() async {
    await us.updateAPIUserInfo();
    logo.value = user.logo!;
    nickName.value = user.nickName!;
    vipType.value = user.vipType!;
  }

  get assets => us.assets;

  Future _getAssetsInfo() async {
    await us.updateAPIAssetsInfo();
    bala.value = assets.bala!;
    gold.value = assets.gold!;
  }

  Future _getVipCardList() async {
    try {
      final result = await httpInstance.get<VipContainerModel>(
          url: 'user/vip/card/list', complete: VipContainerModel.fromJson);
      if (result is VipContainerModel) {
        vipCardTypeList.value = result.vipCardTypeList ?? [];
        if (vipCardTypeList.isNotEmpty) {
          onVipCardItem(0);
          for (int i = 0; i < vipCardTypeList.length; i++) {
            if (vipCardTypeList[i].vipCardList!.isNotEmpty) {
              for (int y = 0; y < vipCardTypeList[i].vipCardList!.length; y++) {
                vipCardTypeList[i]
                    .vipCardList?[y]
                    .types
                    ?.add(RechargePayTypeModel.balance());
              }
            }
          }
        }
      }
    } catch (_) {}
  }

  ///浅网会员 2  萝莉岛会员 5   至尊会员 8
  void onVipCardItem(int index) async {
    if (vipCardTypeList.isNotEmpty) {
      imageSource =
          vipCardTypeList[index].cardType == 4 ? imgList[0] : imgList[1];
      update();
    }
  }

  void onSubmitVip(List<VipCardModel> vipCardList) =>
      SelectVipPayTypeBottomSheet(
        vipCardList: vipCardList,
        onPay: (selected, disprice, cardId) async {
          if (selected.isBalance && bala.value < disprice) {
            EasyToast.show('余额不足');
            return;
          }
          bool isInitWindow = kIsWeb && !selected.isBalance;
          dynamic newWindow;
          if (isInitWindow) {
            newWindow = window.open('', '_blank');
          }
          final result = await FutureLoadingDialog(
            Api.getRechargeUrl(
              RechargeRequestModel.vip(
                money: disprice.toString(),
                payType: selected,
                cardId: cardId,
              ),
            ),
          ).show();
          if (result == null) {
            if (selected.isBalance) {
              EasyToast.show('购买成功');
              _getUserInfo();
              _getAssetsInfo();
              return;
            }
            return;
          }
          Navigator.push(
              Get.context!,
              MaterialPageRoute(
                  builder: (context) => const RechargeHintPage()));
          payUrl.value = result.url;
          if (isInitWindow) {
            newWindow.location.href = result.url;
          } else {
            jumpExternalAddress(payUrl.value, null);
          }
          return;
        },
      ).show();

  Future _getAnnVip() async {
    try {
      final result = await httpInstance.get<AnnVipModel>(
          url: 'sys/ann/List', complete: AnnVipModel.fromJson);
      if (result is AnnVipModel) {
        annVip.value = result;
      }
    } catch (_) {}
  }

  Future _getUserExchangeIntegral() async {
    try {
      final result = await httpInstance.get<PointsRedemptionModel>(
          url: 'signIn/userExchangeIntegralPrizes',
          complete: PointsRedemptionModel.fromJson);
      if (result is PointsRedemptionModel) {
        exchangeIntegral = result;
      }
    } catch (_) {}
  }

  Future postExchange(int prizeId) async {
    showCustomDialog(Get.context!, "兑换中,请稍候..");
    try {
      await httpInstance.post(url: 'signIn/exchange', body: {
        'prizeId': prizeId,
      });
      EasyToast.show('兑换成功');
    } catch (_) {}
    closeDialog(Get.context!);
  }
}
