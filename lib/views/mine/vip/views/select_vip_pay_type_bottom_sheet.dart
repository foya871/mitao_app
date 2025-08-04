import 'package:mitao_app/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/easy_toast.dart';
import '../../../../components/inkwell_button.dart';
import '../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../model/mine/vip_card_model.dart';
import '../../../../model/pay/recharge_pay_type_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import 'countdown_progress_indicator.dart';

class SelectVipPayTypeBottomSheet extends SelectPayTypeBottomSheet {
  SelectVipPayTypeBottomSheet({
    super.onPay,
    super.autoBackOnPay,
    required super.vipCardList,
  }) : super(onKf: () => kOnLineService());
}

typedef TapCallBack = void Function(
    RechargePayTypeModel model, double disprice, int cardId);

class SelectPayTypeBottomSheet extends AbstractBottomSheet {
  final TapCallBack? onPay;
  final VoidCallback? onKf;
  final bool? autoBackOnPay;
  List<VipCardModel> vipCardList = [];

  SelectPayTypeBottomSheet({
    this.onPay,
    this.onKf,
    this.autoBackOnPay,
    required this.vipCardList,
  });

  Widget _buildTitle() {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '选择支付方式',
                style: TextStyle(
                  color: Styles.color.primaryText,
                  fontSize: Styles.fontSize.lm,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.centerRight,
            child: Image.asset(Assets.iconClose, width: 14.w, height: 14.w)
                .onTap(() => Get.back()),
          ),
        ),
      ],
    );
  }

  // Widget _buildAmount() {
  //   final yuan = '$amount元';
  //   return EasyRichText(
  //     '支付金额：$yuan',
  //     defaultStyle: TextStyle(
  //       color: Styles.color.primaryText,
  //       fontWeight: FontWeight.bold,
  //       fontSize: Styles.fontSize.sm,
  //     ),
  //     patternList: [
  //       EasyRichTextPattern(
  //         targetString: yuan,
  //         style: TextStyle(color: Styles.color.primary),
  //       )
  //     ],
  //   );
  // }

  Widget _buildPayTypes(_CheckController _) {
    if (_.payTypess.isEmpty) {
      return Text(
        '暂无可用支付方式',
        style: TextStyle(color: Styles.color.toastText),
      );
    }
    final rows = _.payTypess.map((model) {
      String icon;
      if (model.isAlipay) {
        icon = Assets.iconAli;
      } else if (model.isWechat) {
        icon = Assets.iconWx;
      } else if (model.isUnionPay) {
        icon = Assets.iconYsf;
      } else {
        icon = Assets.iconPayBalance;
      }

      final row = Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(icon, width: 37.w, height: 37.w).paddingRight(10.w),
              Text(
                model.name,
                style: TextStyle(
                  color: Styles.color.primaryText,
                  fontSize: Styles.fontSize.sm,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
          Obx(
            () => _.isSelected(model)
                ? Image.asset(Assets.iconChecked, width: 22.w, height: 22.w)
                : Image.asset(Assets.iconCheck, width: 22.w, height: 22.w),
          )
        ],
      );

      return InkwellButton(
        height: 37.w,
        child: row,
        onTap: () => _.onTapSelect(model),
      );
    }).toList();
    return Column(children: rows.joinHeight(10.w));
  }

  Widget _buildTips() {
    final style = TextStyle(
      color: Styles.color.primaryText,
      fontSize: Styles.fontSize.s,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('支付提示', style: style),
        Text('1.跳转后请及时付款，超时支付无法到账，需要重新发起', style: style),
        Text('2.每天发起支付不可超过5次，连续发起且未支付，当心账号将回加入黑名单', style: style),
        Text('3.支付通道在夜间比较忙碌，为保证您的体验，尽量选择白天支付', style: style),
      ].joinHeight(8.w),
    );
  }

  Widget _buildVipCard(_CheckController _) {
    void onItemClick(int index) {
      // _.payTypess = types;
      _.onItemClick(index);
    }

    return Container(
      width: double.maxFinite,
      child: CustomScrollView(
        scrollDirection: Axis.vertical,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        slivers: <Widget>[
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return InkWell(
                onTap: () => onItemClick(index),
                child: _buildImgText(index, _),
              );
            }, childCount: vipCardList.length),
          ),
        ],
      ),
    );
  }

  Widget _buildImgText(int index, _CheckController _) {
    return Container(
      width: double.infinity,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(
                bottom: 16.w,
                top: _.vipcardList[index].expiredTime! > 0 ? 15.w : 0.w),
            width: double.infinity,
            height: 52.w,
            child: Stack(
              children: [
                Image.asset(
                  _.vipcardList[index].isSelected == true
                      ? 'assets/mine/img_vip_card_pay_selected.png'
                      : 'assets/mine/img_vip_card_pay_normal.png',
                  width: double.maxFinite,
                  fit: BoxFit.fill,
                ),
                Positioned(
                  left: 15.w,
                  height: 42.w,
                  child: Center(
                    child: Flex(
                      direction: Axis.horizontal,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${_.vipcardList[index].cardName}",
                          style: TextStyle(
                            fontSize: 14.w,
                            color: COLOR.hexColor('#652C0F'),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "${vipCardList?[index].disPrice}元",
                          style: TextStyle(
                            fontSize: 14.w,
                            color: COLOR.hexColor('#FF292D'),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 150.w,
                  height: 42.w,
                  right: 10.w,
                  child: Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "${vipCardList?[index].desc}",
                      maxLines: 2,
                      style: TextStyle(
                        fontSize: 12.w,
                        color: COLOR.hexColor(
                            _.vipcardList[index].isSelected == true
                                ? '#FF0000'
                                : '#333333'),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_.vipcardList[index].expiredTime! > 0)
            Positioned(
              bottom: 60.w,
              left: 16.w,
              child: Container(
                width: 176.w,
                height: 18.w,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image:
                            AssetImage('assets/mine/icon_vip_expired_time.png'),
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.low)),
                child: Row(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(left: 8.w),
                      child: Text(
                        '限时折扣',
                        style: TextStyle(
                          color: COLOR.hexColor('#ffffff'),
                          fontSize: 12.w,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 3.w),
                      child: CountDownProgressIndicator(
                        controller: CountDownController(),
                        valueColor: Colors.transparent,
                        backgroundColor: Colors.transparent,
                        initialPosition: 0,
                        duration: _.vipcardList[index].expiredTime! ~/ 1000,
                        timeTextStyle: TextStyle(
                          color: COLOR.hexColor("#ffffff"),
                          fontSize: 12.w,
                          fontWeight: FontWeight.w400,
                        ),
                        timeFormatter: (seconds) {
                          return Duration(seconds: seconds)
                              .toString()
                              .split('.')[0]
                              .padLeft(8, '0');
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildButton(_CheckController _) {
    return EasyButton(
      '立即付款',
      width: double.infinity,
      height: 40.w,
      textStyle: TextStyle(
        color: Styles.color.whiteText,
        fontSize: Styles.fontSize.sm,
        fontWeight: FontWeight.bold,
      ),
      backgroundColor: Styles.color.primaryLight,
      borderRadius: Styles.borderRaidus.xxl,
      onTap: () async {
        if (_.selected.value.isEmpty) {
          EasyToast.show('没有可用支付方式');
          return;
        }
        if (onPay == null) return;

        // final close = await onPay!(_.selected.value, );
        onPay!(_.selected.value, _.disprice, _.cardId);
        if (autoBackOnPay == true) {
          Get.back();
        }
      },
    );
  }

  Widget _buildFeedback() {
    final style = TextStyle(
        color: Styles.color.greyWhiteText, fontSize: Styles.fontSize.s);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('支付问题反馈，点击', style: style),
        InkwellButton(
          width: 48.w,
          height: 17.w,
          onTap: onKf,
          child: Text(
            '在线客服',
            style: style.copyWith(color: Styles.color.primary),
          ),
        )
      ],
    );
  }

  Widget _buildBody(_CheckController _) {
    return Container(
      height: 432.w + ScreenUtil().bottomBarHeight,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      decoration: BoxDecoration(
        color: Styles.color.lightBgColor,
        borderRadius: Styles.borderRaidus.mTop,
      ),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                _buildTitle(),
                PreferredSize(
                  preferredSize: const Size.fromHeight(1),
                  child: Container(
                    height: 1,
                    color: COLOR.hexColor("#F0F0F0"),
                  ),
                ),
                // _buildAmount(),
                _buildVipCard(_),
                _buildPayTypes(_),
                // _buildTips(),
              ].joinHeight(10.w),
            ),
          ).marginBottom(100.w),
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildButton(_),
                  SizedBox(height: 16.w),
                  _buildFeedback(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build() {
    return GetBuilder<_CheckController>(
      init: _CheckController(vipCardList: vipCardList),
      builder: (_) => _buildBody(_),
    );
  }
}

class _CheckController extends GetxController {
  final selected = RechargePayTypeModel.empty().obs;
  var vipcardList = <VipCardModel>[].obs();
  var disprice = 0.0.obs();
  var cardId = 0.obs();
  List<RechargePayTypeModel> payTypess = <RechargePayTypeModel>[].obs;

  _CheckController({required List<VipCardModel> vipCardList})
      : vipcardList = vipCardList;

  bool isSelected(RechargePayTypeModel model) =>
      model.payMent == selected.value.payMent;

  void onTapSelect(RechargePayTypeModel model) => selected.value = model;

  @override
  void onInit() {
    if (vipcardList.isNotEmpty) {
      for (int i = 0; i < vipcardList.length; i++) {
        vipcardList[i].isSelected = false;
      }
      vipcardList[0].isSelected = true;
      payTypess = vipcardList[0].types!;
      if (payTypess.isNotEmpty) {
        selected.value = payTypess[0];
      }
      disprice = vipcardList[0].disPrice!;
      cardId = vipcardList[0].cardId!;
    }
    super.onInit();
  }

  void onItemClick(int index) {
    for (int i = 0; i < vipcardList.length; i++) {
      vipcardList[i].isSelected = false;
    }
    vipcardList[index].isSelected = true;
    payTypess = vipcardList[index].types!;
    if (payTypess.isNotEmpty) {
      selected.value = payTypess[0];
    }
    disprice = vipcardList[index].disPrice!;
    cardId = vipcardList[index].cardId!;
    update();
  }
}
