/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:34:39
 * @LastEditTime: 2024-11-28 09:54:22
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/main/views/tabs/mine_tab.dart
 */
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/frontpage/controller/mine_tabconfig_controller.dart';
import 'package:mitao_app/views/mine/frontpage/hide_apps_page.dart';
import 'package:mitao_app/views/user_service.dart';

import '../../../../assets/assets.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../utils/utils.dart';
import '../../../community/views/community_vip_view.dart';
import '../../../mine/frontpage/gradien_button.dart';
import '../../../mine/frontpage/mine_navigation.dart';

class MineTab extends StatelessWidget {
  MineTab({super.key});

  final service = Get.find<UserService>();

  void onClick(int index) {
    switch (index) {
      case 1: //消息
        Get.toNamed(Routes.mine_messagepage_content);
        break;
      case 2: //设置
        Get.toNamed(Routes.settingpage);
        break;
      case 3: //用户主页
        Get.toBloggerDetail(userId: service.user.userId!);
        break;
      case 4: //用户编辑
        Get.toNamed(Routes.edituserinfo);
        break;
      case 5: //我的发布
        Get.toNamed(Routes.my_publications);
        break;
      case 6: //我的收藏
        Get.toNamed(Routes.favorite);
        break;
      case 7: //我的关注
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "关注"});
        break;
      case 8: //我的粉丝
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "粉丝"});
        break;
      case 9: //开通会员
        Get.toNamed(Routes.vip);
        break;
      case 10: //拼团
        Get.toNamed(Routes.groupbuymemberspage);
        break;
      case 11: //推广
        Get.toNamed(Routes.profitmain);
        break;
      case 12: // 在线客服
        kOnLineService();
        break;
      case 13: //兑换会员
        Get.toNamed(Routes.exchangevippage);
        break;
      case 14: //邀请码
        Get.toNamed(Routes.invitecodepage);
        break;
      case 15: //设置
        Get.toNamed(Routes.settingpage);
        break;
    }
  }

  _buildTopBlur() {
    return Stack(
      children: [
        ImageView(
          src: "${service.user.logo}",
          width: double.maxFinite,
          height: 314.w,
          fit: BoxFit.cover,
          defaultPlace: AppImagePath.icon_avatar_fill,
        ),
        ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: SizedBox(
              width: double.infinity,
              height: 314.w,
            ),
          ),
        ),
        Container(
          color: COLOR.hexColor("#803C3C3C"),
          width: double.maxFinite,
          height: 314.w,
        ),
      ],
    );
  }

  Widget _buildTralingButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        InkWell(
          onTap: () => onClick(1),
          child: Image(
            image: const AssetImage(AppImagePath.mine_img_mine_messages),
            width: 20.w,
            height: 20.w,
            fit: BoxFit.contain,
          ),
        ),
        20.w.horizontalSpace,
        InkWell(
          onTap: () => onClick(2),
          child: Image(
            image: const AssetImage(AppImagePath.mine_mine_setting),
            width: 20.w,
            height: 20.w,
            fit: BoxFit.contain,
          ),
        ),
        16.w.horizontalSpace,
      ],
    );
  }

  Widget _buildUserInfoView() {
    return Row(
      children: [
        ImageView(
          src: "${service.user.logo}",
          width: 85.w,
          height: 85.w,
          defaultPlace: Assets.avatarplaceholer,
          borderRadius: BorderRadius.circular(85.w),
        ).onOpaqueTap(() {
          onClick(3);
        }),
        8.w.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6.w,
          children: [
            Row(
              children: [
                Text(
                  service.user.nickName!.isNotEmpty
                      ? service.user.nickName!
                      : '游客0000',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                CommunityVipView(vipType: service.user.vipType!)
              ],
            ),
            Text(
              '用户ID：${service.user.userId}',
              style: TextStyle(
                fontSize: 11.sp,
                color: COLOR.color_DBDBDB,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (service.user.label != null)
              TextView(
                text: "${service.user.cityName}${service.user.label}",
                color: COLOR.color_DBDBDB,
                fontSize: 10.w,
              ),
          ],
        ),
        const Spacer(),
        Row(
          children: [
            TextView(
              text: "编辑资料",
              color: Colors.white,
              fontSize: 11.w,
            ),
            4.w.horizontalSpace,
            Image(
              image: const AssetImage(AppImagePath.mine_img_mine_right),
              width: 7.w,
              height: 12.w,
              fit: BoxFit.contain,
            )
          ],
        ).onOpaqueTap(() {
          onClick(4);
        }),
      ],
    ).paddingHorizontal(16.w);
  }

  Widget _buildUserActionInfoView() {
    return Flex(
      direction: Axis.horizontal,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildUserActionInfoItem('发布', '${service.user.dynNum}').onOpaqueTap(
          () {
            onClick(5);
          },
        ),
        _buildUserActionInfoItem('收藏', '${service.user.favoritesNum}')
            .onOpaqueTap(
          () {
            onClick(6);
          },
        ),
        _buildUserActionInfoItem('关注', '${service.user.ua}').onOpaqueTap(
          () {
            onClick(7);
          },
        ),
        _buildUserActionInfoItem('粉丝', '${service.user.bu}').onOpaqueTap(
          () {
            onClick(8);
          },
        ),
      ],
    );
  }

  Widget _buildUserActionInfoItem(String name, String value) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16.w,
            color: Colors.white,
          ),
        ),
        Text(
          name,
          style: TextStyle(
            fontSize: 12.w,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  _buildVIPView() {
    final bgColor = COLOR.hexColor("#f1f1f1");
    return InkWell(
      highlightColor: bgColor,
      splashColor: bgColor,
      onTap: () => onClick(9),
      child: Container(
        padding: EdgeInsets.only(left: 16.w, right: 16.w),
        child: Stack(
          children: [
            Image(
              image: const AssetImage(AppImagePath.mine_img_open_vip_bg_normal),
              width: double.maxFinite,
              height: 58.w,
              fit: BoxFit.fill,
            ),
            Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(top: 5.w),
              padding: EdgeInsets.only(left: 16.w, right: 10.w),
              width: double.maxFinite,
              height: 60.w,
              child: Flex(
                direction: Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    flex: 1,
                    child: Flex(
                      direction: Axis.horizontal,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          service.user.expiredVip!.isEmpty
                              ? "开通会员，畅看海量视频"
                              : '${Utils.dateFmt(service.user.expiredVip!, [
                                      "yyyy",
                                      "-",
                                      "mm",
                                      "-",
                                      "dd"
                                    ])}到期',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FittedBox(
                    child: Image(
                      image: AssetImage(service.user.expiredVip!.isEmpty
                          ? AppImagePath.mine_img_mine_tab_openvip_btn
                          : AppImagePath.mine_img_mine_tab_upgrade_btn),
                      width: 77.w,
                      height: 35.w,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  _buildRechargeAndShare() {
    return Flex(
      direction: Axis.horizontal,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        Obx(
          () => GradienButton(
            textTitle: '充值金币',
            textContent: service.user.loginStatus == 2
                ? '当前余额:0'
                : '当前余额:${service.assets.gold}',
            colorOne: '#ffffff',
            colorTwo: '#ffffff',
            imgSource: 'assets/mine/img_wallet_open.png',
            type: 1,
            service: service,
          ),
        ),
        GradienButton(
          textTitle: '分享赚钱',
          textContent: '邀请好友得VIP',
          colorOne: '#ffffff',
          colorTwo: '#ffffff',
          imgSource: AppImagePath.mine_img_mine_tab_share_tips,
          type: 2,
          service: service,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = COLOR.hexColor("#f1f1f1");
    final MineTabConfigController controller = Get.find();

    return Scaffold(
        backgroundColor: bgColor,
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Obx(() => Stack(
                    children: [
                      _buildTopBlur(),
                      SafeArea(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              SizedBox(height: 9.w),
                              _buildTralingButtons(),
                              _buildUserInfoView(),
                              12.w.verticalSpace,
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: TextView(
                                      text: '${service.user.personSign}'.isEmpty
                                          ? '才不是懒得写签名呢，只是这个人很神秘！'
                                          : '${service.user.personSign}',
                                      style: TextStyle(
                                        fontSize: 14.w,
                                        color: Colors.white,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  (service.user.account?.isEmpty == true
                                          ? Image.asset(
                                              AppImagePath.mine_bg_login,
                                              width: 60.w,
                                              height: 23.w,
                                            )
                                          : Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 7.w,
                                                  vertical: 3.w),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withValues(alpha: 0.5),
                                                border: Border.all(
                                                  color: Colors.white,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20.w),
                                              ),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    "${service.user.account}",
                                                    style: TextStyle(
                                                        fontSize: 11.w,
                                                        color: Colors.white),
                                                  ),
                                                  SizedBox(width: 4.w),
                                                  Image.asset(
                                                    AppImagePath
                                                        .mine_ic_account_change,
                                                    width: 14.w,
                                                  )
                                                ],
                                              ),
                                            ))
                                      .onTap(() {
                                    Get.toNamed(Routes.loginregist);
                                  })
                                ],
                              ).paddingHorizontal(14.w),
                              20.w.verticalSpace,
                              _buildUserActionInfoView(),
                              20.w.verticalSpace,
                              _buildVIPView(),
                              _buildRechargeAndShare(),
                              if (GetPlatform.isAndroid) const HideAppsPage(),
                              Visibility(
                                visible: controller.buyStatus,
                                child: InkWell(
                                  onTap: () => onClick(10),
                                  child: Container(
                                    margin: EdgeInsets.only(
                                        left: 16.w, right: 16.w, top: 10.w),
                                    child: ImageView(
                                        src: controller.buyImg,
                                        width: double.infinity,
                                        height: 52.w),
                                  ),
                                ),
                              ),
                              Padding(padding: EdgeInsets.only(top: 10.w)),
                              MineNavigation(service),
                              Padding(padding: EdgeInsets.only(top: 10.w)),
                              Visibility(
                                visible: controller.promoStatus,
                                child: InkWell(
                                  onTap: () => onClick(11),
                                  child: Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 16.w, vertical: 10.w),
                                    child: ImageView(
                                        src: controller.promoImg,
                                        width: double.infinity,
                                        height: 52.w),
                                  ),
                                ),
                              ),
                            ]),
                      ),
                    ],
                  )),
            ),
            Positioned(
              right: 20,
              bottom: 0,
              child: InkWell(
                onTap: () => onClick(12),
                child: Image.asset(
                  AppImagePath.mine_img_mine_index_online,
                  width: 46.w,
                  height: 46.w,
                ),
              ),
            ),
          ],
        ));
  }
}
