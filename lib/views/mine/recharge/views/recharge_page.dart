import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/recharge/controllers/recharge_page_controller.dart';
import 'package:mitao_app/views/mine/recharge/views/recharge_card_item.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../utils/ad_jump.dart';

class RechargePage extends GetView<RechargePageController> {
  const RechargePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Column(
        children: <Widget>[
          Expanded(
            child: _buildContentView(context),
          ),
          _buildBottomView(context),
        ],
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        iconSize: 20.w,
        icon: const Icon(
          Icons.arrow_back_ios,
          color: Colors.grey,
        ),
        onPressed: () => onBackClick(context),
      ),
      title: Text("充值金币",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#333333"),
            fontSize: 17.sp,
            fontWeight: FontWeight.w600,
          )),
      centerTitle: true,
      actions: <Widget>[
        Container(
          padding: EdgeInsets.all(15.w),
          child: Text(
            "记录",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor("#666666"),
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ).onOpaqueTap(() {
          onRecordClick(context);
        }),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: COLOR.hexColor("#F0F0F0"),
        ),
      ),
    );
  }

  Widget _buildContentView(BuildContext context) {
    return GetBuilder<RechargePageController>(
        init: RechargePageController(),
        builder: (controller) {
          return KeepAliveWrapper(
              child: CustomScrollView(
            slivers: <Widget>[
              SliverToBoxAdapter(
                child: Container(
                  constraints: BoxConstraints(
                    minWidth: double.infinity,
                    minHeight: 90.w,
                  ),
                  margin: EdgeInsets.only(top: 12.w),
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage('assets/mine/icon_recharge_bg.png'),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.low)),
                  child: Container(
                    padding: EdgeInsets.only(left: 20.w),
                    width: double.maxFinite,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '金币余额: ',
                          style: TextStyle(
                            color: COLOR.hexColor('#333333'),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${controller.gold}',
                          style: TextStyle(
                            color: COLOR.hexColor('#333333'),
                            fontSize: 25.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(height: 20.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '请选择充值金额',
                          maxLines: 1,
                          style: TextStyle(
                            color: COLOR.hexColor('#333333'),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _buildGoldCardView(context, controller),
              SliverToBoxAdapter(
                child: Column(
                  children: <Widget>[
                    SizedBox(height: 10.w),
                  ],
                ),
              ),
            ],
          ));
        }).baseMarginHorizontal;
  }

  Widget _buildGoldCardView(
      BuildContext context, RechargePageController controller) {
    return SliverGrid(
        delegate: SliverChildBuilderDelegate(
            (_, index) => RechargeCardItem(
                  data: controller.goldVipList[index],
                ).onOpaqueTap(() {
                  controller.onGoldCardItem(index);
                }),
            childCount: controller.goldVipList.length),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 8.w,
            childAspectRatio: 112 / 95));
  }

  Widget _buildBottomView(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.w),
      child: Column(
        children: [
          InkWell(
            onTap: () => onShowBottomClick(context),
            child: Container(
              margin: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 10.w),
              width: double.maxFinite,
              height: 48.w,
              decoration: BoxDecoration(
                color: COLOR.hexColor('#F52443'),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Flex(
                direction: Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "立即充值",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: InkWell(
              highlightColor: Styles.color.bgColor,
              splashColor: Styles.color.bgColor,
              onTap: () => onJumpOnline(),
              child: Text.rich(
                TextSpan(
                  children: <InlineSpan>[
                    TextSpan(
                        text: '支付问题反馈，点击联系',
                        style: TextStyle(
                            color: COLOR.hexColor('#666666'), fontSize: 12.sp)),
                    TextSpan(
                        text: '在线客服',
                        style: TextStyle(
                            color: COLOR.hexColor('#F52443'), fontSize: 12.sp)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  void onRecordClick(BuildContext context) {
    Get.toNamed(Routes.rechargeRecord);
  }

  void onShowBottomClick(BuildContext context) => controller.onSubmitGold();

  void onJumpOnline() {
    kOnLineService();
  }
}
