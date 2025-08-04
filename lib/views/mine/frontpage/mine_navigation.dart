import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../user_service.dart';
import '../../../utils/color.dart';
import 'controller/mine_index_controller.dart';

class MineNavigation extends StatelessWidget {
  final UserService service;

  const MineNavigation(this.service, {super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MineIndexController>(
      init: MineIndexController(),
      builder: (controller) {
        return Container(
          margin: EdgeInsets.only(left: 16.w, right: 16.w),
          padding: EdgeInsets.only(top: 16.w, bottom: 16.w),
          decoration: BoxDecoration(
            color: COLOR.hexColor('#ffffff'),
            borderRadius: BorderRadius.circular(6.0),
          ),
          width: double.maxFinite,
          height: 249.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(left: 16.w),
                child: Text(
                  '常用功能',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: COLOR.hexColor('#666666'),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(padding: EdgeInsets.only(top: 10.w)),
              Expanded(
                child: CustomScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  slivers: <Widget>[
                    SliverGrid(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          // crossAxisSpacing: 5,
                          mainAxisSpacing: 5.0,
                          childAspectRatio: 1.6,
                        ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return _buildImgText(
                              !kIsWeb
                                  ? controller.images[index]
                                  : controller.imagesWeb[index],
                              !kIsWeb
                                  ? controller.titles[index]
                                  : controller.titlesWeb[index],
                              !kIsWeb
                                  ? controller.indexNum[index]
                                  : controller.indexNumWeb[index],
                              controller);
                        },
                            childCount: !kIsWeb
                                ? controller.titles.length
                                : controller.titlesWeb.length)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImgText(String imgSource, String title, int index,
      MineIndexController controller) {
    return InkWell(
      onTap: () => controller.onCLickNavigation(index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            imgSource,
            width: 30.w,
            height: 30.w,
          ),
          2.w.verticalSpace,
          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              color: COLOR.hexColor('#999999'),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
