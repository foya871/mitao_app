import 'package:carousel_slider/carousel_slider.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/frontpage/marqueer_vip.dart';
import 'package:mitao_app/views/mine/vip/controllers/vip_page_controller.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/mine/vip/views/vip_privilege_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/ImageView.dart';
import '../../../../model/mine/vip_card_model.dart';
import '../../../../utils/ad_jump.dart';

class VipPage extends GetView<VipPageController> {
  int indexCard = 0;

  VipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          'assets/mine/img_vip_back_bg.png',
          width: double.maxFinite,
          fit: BoxFit.cover,
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: _buildAppBar(context),
          body: Column(
            children: [
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    _buildContentView(context),
                    _buildVipContent(context),
                    _buildVipPrivilegeView(0),
                  ],
                ),
              )),
              _buildBottomBtnView(context),
            ],
          ),
        ),
      ],
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      leading: IconButton(
        iconSize: 20.w,
        icon: const Icon(
          Icons.arrow_back_ios,
          color: Colors.white,
        ),
        onPressed: () => onBackClick(context),
      ),
      title: ShaderMask(
        shaderCallback: (Rect bounds) {
          return LinearGradient(
            begin: Alignment.center,
            end: Alignment.bottomCenter,
            colors: [COLOR.hexColor('#F1DFB0'), COLOR.hexColor('#BD9052')],
          ).createShader(bounds);
        },
        blendMode: BlendMode.srcATop,
        child: Text("会员中心",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor("#fff"),
              fontSize: 16.w,
              fontWeight: FontWeight.w600,
            )),
      ),
      centerTitle: true,
      actions: <Widget>[
        Container(
          padding: EdgeInsets.all(15.w),
          child: Text(
            "记录",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor("#fff"),
              fontSize: 14.w,
              fontWeight: FontWeight.w400,
            ),
          ),
        ).onOpaqueTap(() {
          onRecordClick(context);
        }),
      ],
    );
  }

  Widget _buildVipContent(BuildContext context) {
    return Obx(() => Container(
          height: 230.w,
          padding: EdgeInsets.only(top: 18.w),
          child: CarouselSlider.builder(
              itemCount: controller.vipCardTypeList.isNotEmpty
                  ? controller.vipCardTypeList.length
                  : 0,
              itemBuilder: (context, index, pageViewIndex) {
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(10.0)),
                      child: ImageView(
                        src:
                            "${controller.vipCardTypeList.isNotEmpty ? controller.vipCardTypeList[index].img : ''}",
                        vertical: true,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Positioned(
                    //   bottom: 40.w,
                    //   child: Text(
                    //     '${controller.vipCardTypeList.isNotEmpty ? controller.vipCardTypeList[index].desc : ''}',
                    //     style: TextStyle(
                    //       color: COLOR.hexColor('#151515'),
                    //       fontSize: 12.0,
                    //       fontWeight: FontWeight.w600,
                    //     ),
                    //   ),
                    // ),
                  ],
                );
              },
              options: CarouselOptions(
                  height: double.infinity,
                  aspectRatio: 2.0,
                  enlargeCenterPage: true,
                  viewportFraction: 0.4,
                  onPageChanged: (index, reason) {
                    indexCard = index;
                    controller.onVipCardItem(index);
                  }
                  // enlargeStrategy: CenterPageEnlargeStrategy.height,
                  )),
        ));
  }

  Widget _buildContentView(BuildContext context) {
    return _buildTopView();
  }

  Widget _buildTopView() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        height: 30.w,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: COLOR.hexColor('#80000000'),
          borderRadius: Styles.borderRaidus.m,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(Assets.iconNotice, width: 16.w, height: 16.w),
            SizedBox(width: 10.w),
            Obx(
              () =>
                  Expanded(child: MarqueerVip.deducts(controller.annVip.value)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVipPrivilegeView(int index) {
    return const VipPrivilegeItemView();
  }

  Widget _buildBottomBtnView(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: 111.w,
      padding: EdgeInsets.symmetric(vertical: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: InkWell(
              onTap: () => onShowBottomClick(
                  context, controller.vipCardTypeList[indexCard].vipCardList),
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
                      "开通会员",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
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
    Get.toNamed(Routes.vipRecord);
  }

  void onShowBottomClick(
          BuildContext context, List<VipCardModel>? vipCardList) =>
      controller.onSubmitVip(vipCardList!);

  void onJumpOnline() {
    kOnLineService();
  }
}
