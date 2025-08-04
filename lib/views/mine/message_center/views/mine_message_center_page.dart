import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/color.dart';

import '../controllers/mine_message_center_page_controller.dart';

class MineMessageCenterPage extends GetView<MineMessageCenterPageController> {
  const MineMessageCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: "消息中心",
        isShowBottomLine: true,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return BaseRefreshWidget(
      controller,
      child: Obx(
        () => Column(
          children: [
            itemMessageView(
              imagePath: 'assets/mine/icon_interaction_message.png',
              title: '互动消息',
              content:
                  '${controller.interactiveMessages.value.content ?? "暂无消息"}',
            ),
            itemMessageView(
              imagePath: 'assets/mine/icon_new_follow.png',
              title: '新关注我的',
              content:
                  '${controller.newFollowerMessages.value.content ?? "暂无消息"}',
            ),
            itemMessageView(
              imagePath: 'assets/mine/icon_message_online_service.png',
              title: '在线客服',
              content: '有什么问题您和我说哦，我马上来帮您～',
            ),
            itemMessageView(
              imagePath: 'assets/mine/icon_system_notification.png',
              title: '系统通知',
              content: '${controller.systemMessagess.value.content ?? "暂无消息"}',
            ),
          ],
        ),
      ),
    );
  }

  itemMessageView({
    required String imagePath,
    required String title,
    required String content,
    bool? isShowRedHint,
  }) {
    return Container(
      width: double.infinity,
      height: 50.h,
      margin: EdgeInsets.only(top: 20.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: InkWell(
        onTap: () {
          switch (title) {
            case '互动消息':
              Get.toNamed(Routes.mine_interaction_messages);
              break;
            case '新关注我的':
              // Get.toNamed(Routes.mine_fans_followers,
              //     parameters: {'title': "新关注我的"});
              Get.toNamed(Routes.mine_new_followers);
              break;
            case '在线客服':
              kOnLineService();
              break;
            case '系统通知':
              Get.toNamed(Routes.mine_system_notifications);
              break;
            default:
              break;
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(imagePath),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: title,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: COLOR.color_333333,
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    TextView(
                      text: content,
                      fontSize: 12.sp,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      color: COLOR.color_999999,
                    ),
                  ],
                ),
              ),
            ),
            isShowRedHint == true
                ? Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_FF0000,
                      borderRadius: BorderRadius.circular(6.w),
                    ),
                  )
                : SizedBox.shrink(),
            Container(
              width: 25.w,
              alignment: Alignment.center,
              child: Icon(
                Icons.chevron_right,
                size: 25.w,
                color: COLOR.color_999999,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
