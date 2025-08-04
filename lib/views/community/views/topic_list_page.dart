import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/controllers/topic_page_controller.dart';
import 'package:mitao_app/views/community/views/topic_cell.dart';

import '../../../generate/app_image_path.dart';

class TopicListPage extends GetView<TopicPageController> {
  const TopicListPage({super.key});

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Container(
        padding: EdgeInsets.all(20.w),
        child: Image.asset(
          AppImagePath.images_icons_base_ic_back_grey,
          width: 9.w,
          height: 16.w,
        ),
      ).onOpaqueTap(() {
        onBackClick(context);
      }),
      title: Text("所有圈子",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#333333"),
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          )),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.w),
        child: Container(
          height: 1.w,
          color: COLOR.hexColor("#F0F0F0"),
        ),
      ),
    );
  }

  Widget _buildBodyView(BuildContext context) {
    return Obx(() {
      return ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemBuilder: (_, index) {
          if (controller.topics.isNotEmpty) {
            return TopicCell(
              topic: controller.topics[index],
            ).onOpaqueTap(() {
              final vc = Get.find<TopicPageController>();
              if (Get.parameters["type"] == "1") {
                Navigator.pop(context);
                vc.changeTopic(controller.topics[index].name ?? '');
                return;
              }
              Get.toTopicDetail(name: controller.topics[index].name ?? '');
            });
          } else {
            return const NoData().marginOnly(top: 200.w);
          }
        },
        separatorBuilder: (_, __) => SizedBox(height: 20.w),
        itemCount: controller.topics.isNotEmpty ? controller.topics.length : 1,
      ).marginOnly(top: 14.w, left: 14.w, right: 14.w);
    });
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: BaseRefreshWidget(
        controller,
        child: _buildBodyView(context),
      ),
    );
  }
}
