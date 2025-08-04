import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../assets/assets.dart';
import '../assets/styles.dart';
import '../components/easy_button.dart';
import '../components/easy_toast.dart';
import '../components/inkwell_button.dart';
import '../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../model/pay/recharge_pay_type_model.dart';
import '../utils/enum.dart';
import '../utils/extension.dart';

class DefaultSelectPayTypeBottomSheet extends SelectPayTypeBottomSheet {
  DefaultSelectPayTypeBottomSheet({
    required super.amount,
    required super.payTypes,
    super.onPay,
    super.autoBackOnPay,
  }) : super(onKf: () => kOnLineService());
}

class SelectPayTypeBottomSheet extends AbstractBottomSheet {
  final List<RechargePayTypeModel> payTypes;
  final String amount;
  final FutureOrValueCallback<RechargePayTypeModel, bool?>? onPay;
  final VoidCallback? onKf;
  final bool? autoBackOnPay;

  SelectPayTypeBottomSheet({
    required this.amount,
    required this.payTypes,
    this.onPay,
    this.onKf,
    this.autoBackOnPay,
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

  Widget _buildAmount() {
    final yuan = '$amount元';
    return EasyRichText(
      '支付金额：$yuan',
      defaultStyle: TextStyle(
        color: Styles.color.primaryText,
        fontWeight: FontWeight.bold,
        fontSize: Styles.fontSize.sm,
      ),
      patternList: [
        EasyRichTextPattern(
          targetString: yuan,
          style: TextStyle(color: Styles.color.primary),
        )
      ],
    );
  }

  Widget _buildPayTypes(_CheckController _) {
    if (payTypes.isEmpty) {
      return Text(
        '暂无可用支付方式',
        style: TextStyle(color: Styles.color.toastText),
      );
    }
    final rows = payTypes.map((model) {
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

        final close = await onPay!(_.selected.value);
        if (autoBackOnPay == true || close == true) {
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
                _buildAmount(),
                _buildPayTypes(_),
                _buildTips(),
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
      init: _CheckController(defaultSelected: payTypes.firstOrNull),
      builder: (_) => _buildBody(_),
    );
  }
}

class _CheckController extends GetxController {
  final RechargePayTypeModel? _default;
  final selected = RechargePayTypeModel.empty().obs;

  _CheckController({required RechargePayTypeModel? defaultSelected})
      : _default = defaultSelected;

  bool isSelected(RechargePayTypeModel model) =>
      model.payMent == selected.value.payMent;

  void onTapSelect(RechargePayTypeModel model) => selected.value = model;

  @override
  void onInit() {
    if (_default != null) {
      selected.value = _default;
    }
    super.onInit();
  }
}
