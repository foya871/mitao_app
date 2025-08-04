import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/record/controllers/recharge_record_controller.dart';
import 'package:mitao_app/views/mine/record/views/vip_record_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RechargeRecordPage extends GetView<RechargeRecordController> {
  const RechargeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: BaseRefreshWidget(
        controller,
        child: _buildContentView(context),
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
      title: Text("记录",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#333333"),
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          )),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 0.5,
          color: COLOR.hexColor("#F0F0F0"),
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
          return VipRecordItem(
            data: controller.list[index],
          ).onOpaqueTap(() {});
        },
        separatorBuilder: (_, __) => SizedBox(height: 10.w),
        itemCount: controller.list.length,
      );
    }).baseMarginHorizontal;
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }
}
