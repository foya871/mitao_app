import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data_scroll_view.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/mine/fans_follower_model.dart';
import 'package:mitao_app/model/mine/official_community_model.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/color.dart';
import '../../../../generate/app_image_path.dart';
import '../controllers/fans_followers_page_controller.dart';

class FansFollowersPage extends StatefulWidget {
  const FansFollowersPage({super.key});

  @override
  _FansFollowersPageState createState() => _FansFollowersPageState();
}

class _FansFollowersPageState extends State<FansFollowersPage> {
  final controller = Get.find<FansFollowersPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        title: Obx(() => TextView(text: controller.title.value)),
        isShowBottomLine: true,
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () {
            bool isHaveData = false;
            if (controller.title.value == "官方社群") {
              isHaveData = controller.ocLists.value.length > 0;
            } else {
              isHaveData = controller.list.value.length > 0;
            }
            return isHaveData
                ? ListView.builder(
                    itemCount: controller.title.value == "官方社群"
                        ? controller.ocLists.value.length
                        : controller.list.value.length,
                    itemBuilder: (context, index) {
                      return controller.title.value == "官方社群"
                          ? _itemOCView(controller.ocLists.value[index])
                          : _itemFansFollowerView(
                              controller.list.value[index], index);
                    },
                  )
                : const NoDataScrollView();
          },
        ),
      ),
    );
  }

  Widget _itemFansFollowerView(FansFollowerModel model, int index) {
    return Container(
      height: 44.h,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            src: model.logo ?? "",
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
            defaultPlace: Assets.avatarplaceholer,
            borderRadius: BorderRadius.circular(20.w),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: TextView(
                text: "${model.nickName}",
                fontSize: 14.sp,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _followButton(model, index),
        ],
      ),
    );
  }

  Widget _itemOCView(OfficialCommunityModel model) {
    return Container(
      height: 44.h,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            AppImagePath.icon_telegram,
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: TextView(
                text: "${model.name}",
                fontSize: 14.sp,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              SmartDialog.showLoading(msg: '操作中...');
              jumpExternalAddress(model.link ?? "", null);
              SmartDialog.dismiss();
            },
            child: Container(
              width: 70.w,
              height: 25.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: COLOR.color_FF4340,
                borderRadius: BorderRadius.circular(19.w),
              ),
              child: TextView(
                text: "加入",
                fontSize: 12.sp,
                color: COLOR.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _followButton(FansFollowerModel model, int index) {
    // 我的粉丝还是取isAttention， 我的关注取自定义的attention 默认位true
    final isAttention = controller.title.value == "粉丝"
        ? (model.isAttention ?? false)
        : model.attention;
    return GestureDetector(
      onTap: () async {
        SmartDialog.showLoading(msg: '操作中...');
        if (isAttention) {
          await controller.follwersCancel(toUserId: model.userId ?? 0);
        } else {
          await controller.follwers(toUserId: model.userId ?? 0);
        }
        if (controller.title.value == "粉丝") {
          controller.list.value[index].isAttention = !isAttention;
        } else {
          controller.list.value[index].attention = !isAttention;
        }
        SmartDialog.dismiss();
        setState(() {});
      },
      child: Container(
        width: 70.w,
        height: 25.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isAttention ? Colors.white : COLOR.color_FF4340,
          border: isAttention
              ? Border.all(color: COLOR.color_FFB5B5, width: 1)
              : null,
          borderRadius: BorderRadius.circular(19.w),
        ),
        child: TextView(
          // 粉丝、、关注了：取关，没关注：互相关注
          text: controller.title.value == "粉丝"
              ? (isAttention ? "取关" : "互相关注")
          // 自己的关注 关注了：取关， 没关注：回关
              : (isAttention ? "取关" : "回关"),
          fontSize: 12.sp,
          color: isAttention ? COLOR.color_FF4340 : COLOR.white,
        ),
      ),
    );
  }
}
