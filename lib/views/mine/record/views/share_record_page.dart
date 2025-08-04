import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/record/controllers/share_record_controller.dart';
import 'package:mitao_app/views/mine/record/views/share_record_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../generate/app_image_path.dart';

class ShareRecordPage extends GetView<ShareRecordController> {
  const ShareRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: BaseRefreshWidget(
        controller,
        child: Column(
          children: <Widget>[
            SizedBox(height: 20.w),
            Expanded(
              child: _buildContentView(context),
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Container(
        padding: EdgeInsets.all(20.w),
        child: Image.asset(
          AppImagePath.images_icons_base_ic_back_white,
          width: 9.w,
          height: 16.w,
        ),
      ).onOpaqueTap(() {
        onBackClick(context);
      }),
      title: Text("我的分享",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#fff"),
            fontSize: 17.sp,
            fontWeight: FontWeight.w500,
          )),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(30.w),
        child: Column(
          children: <Widget>[
            Container(
              height: 0.5,
              color: COLOR.hexColor("#393549"),
            ),
            Row(
              children: <Widget>[
                Text(
                  '我的推广人数：',
                  style: TextStyle(
                    color: COLOR.hexColor("#fff"),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                Obx(() {
                  return Text(
                    '${controller.inviteUserNum.value}',
                    style: TextStyle(
                      color: COLOR.hexColor("#eb29c6"),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  );
                }),
              ],
            ).baseMarginLtr,
          ],
        ),
      ),
    );
  }

  Widget _buildContentView(BuildContext context) {
    return Obx(() {
      if (controller.list.isEmpty) {
        return ListView.builder(
          itemBuilder: (_, index) {
            return const SizedBox.shrink();
          },
          itemCount: 1,
        );
      }
      return ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemBuilder: (_, index) {
          return ShareRecordItem(
            data: controller.list[index],
          ).onOpaqueTap(() {});
        },
        separatorBuilder: (_, __) => SizedBox(height: 22.w),
        itemCount: controller.list.length,
      );
    }).baseMarginHorizontal;
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }
}
