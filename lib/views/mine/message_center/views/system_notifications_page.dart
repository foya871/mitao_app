/*
 * @Author: wangdazhuang
 * @Date: 2024-10-16 22:37:51
 * @LastEditTime: 2024-10-19 14:39:15
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/mine/message_center/views/system_notifications_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';

import '../controllers/system_notifications_page_controller.dart';

class SystemNotificationsPage extends StatelessWidget {
  const SystemNotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: "系统通知",
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return GetBuilder<SystemNotificationsPageController>(builder: (controller) {
      return BaseRefreshWidget(
        controller,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: ListView.builder(
            itemBuilder: (context, index) {
              final item = controller.items[index];
              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: COLOR.hexColor("#F5F5F5"),
                    borderRadius: BorderRadius.circular(4.w)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.producerName ?? '',
                      style: kTextStyle(COLOR.color_333333,
                          fontsize: 15.w, weight: FontWeight.bold),
                    ),
                    SizedBox(height: 3.w),
                    Text(
                      Utils.dateFmt(item.createdAt ?? '',
                          ['yyyy', '-', 'mm', '-', 'dd', " ", "HH", ":", "mm"]),
                      style: kTextStyle(COLOR.color_999999, fontsize: 10.w),
                    ),
                    SizedBox(height: 14.w),
                    Text(
                      item.content ?? '',
                      style: kTextStyle(COLOR.color_999999, fontsize: 12.w),
                    ),
                  ],
                ).paddingSymmetric(horizontal: 10.w, vertical: 15.w),
              ).marginBottom(10.w);
            },
            itemCount: controller.items.length,
          ),
        ).paddingSymmetric(vertical: 10.w),
      );
    });
  }
}
