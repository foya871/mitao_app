import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data_scroll_view.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/mine/message_conter_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/mine/message_center/controllers/interaction_messages_page_controller.dart';

import '../../../../assets/styles.dart';

class InteractionMessagesPage
    extends GetView<InteractionMessagesPageController> {
  const InteractionMessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: "互动消息",
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return BaseRefreshWidget(
      controller,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () => controller.interactiveMessages.value.length > 0
              ? ListView.builder(
                  itemCount: controller.interactiveMessages.value.length,
                  itemBuilder: (BuildContext context, int index) {
                    return _buildItemView(
                        controller.interactiveMessages.value[index]);
                  },
                )
              : NoDataScrollView(),
        ),
      ),
    );
  }

  Widget _buildItemView(MessageConterModel model) {
    return Container(
      margin: EdgeInsets.only(bottom: 15.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImageView(
                src: model.producerLogo ?? "",
                width: 44.w,
                height: 44.w,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(20.w),
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                        text: model.producerName ?? "",
                        fontSize: 14.sp,
                        color: COLOR.color_333333,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 3.h),
                      TextView(
                        text: model.quoteMsg?.quoteSubContent ?? "",
                        fontSize: 10.sp,
                        color: COLOR.color_999999,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              ImageView(
                src: model.quoteMsg?.quoteSubImg ?? "",
                width: 44.w,
                height: 44.w,
                fit: BoxFit.cover,
                borderRadius: Styles.borderRadius.m,
              ),
            ],
          ),
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(left: 60.w),
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: COLOR.color_D5D5D5,
                    borderRadius: BorderRadius.circular(10.w),
                  ),
                  child: TextView(
                    text: model.msgActionDesc ?? "",
                    fontSize: 10.sp,
                    color: COLOR.color_666666,
                  ),
                ),
                Visibility(
                  visible: model.informationType == 4,
                  child: Container(
                    margin: EdgeInsets.only(left: 15.w),
                    child: Icon(
                      Icons.thumb_up_off_alt_outlined,
                      color: COLOR.color_999999,
                      size: 19.w,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
