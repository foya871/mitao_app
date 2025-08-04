import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/views/mine/frontpage/points_redemption.dart';
import 'package:mitao_app/views/mine/vip/controllers/vip_page_controller.dart';

import '../../../../utils/color.dart';

class VipPrivilegeItemView extends StatelessWidget {
  const VipPrivilegeItemView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      child: GetBuilder<VipPageController>(
          init: VipPageController(),
          builder: (controller) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Flex(
                  direction: Axis.horizontal,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/mine/img_mine_vip_title.png',
                        width: 126.w, height: 38.w)
                  ],
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 26.w, vertical: 15.w),
                  child: Image.asset(
                    controller.imageSource.isEmpty
                        ? 'assets/mine/img_white_bg.png'
                        : controller.imageSource,
                    width: double.maxFinite,
                    // height: double.maxFinite,
                  ),
                ),
                Padding(padding: EdgeInsets.only(top: 18.w)),
                PreferredSize(
                  preferredSize: const Size.fromHeight(2),
                  child: Container(
                    height: 1,
                    color: COLOR.hexColor("#F0F0F0"),
                  ),
                ),
                Padding(padding: EdgeInsets.only(top: 15.w)),
                PointsRedemption(controller),
              ],
            );
          }),
    );
  }
}
