/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-19 11:26:07
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-23 21:42:57
 * @FilePath: /mitao_app/lib/src/modules/picture_list/view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/picture_cell/picture_cell.dart';

import 'controller.dart';

class PictureListView extends StatefulWidget {
  const PictureListView({
    super.key,
  });

  @override
  State<PictureListView> createState() => _PictureListViewState();
}

class _PictureListViewState extends State<PictureListView> {
  final PictureListController controller = Get.put(PictureListController());

  final refreshController = EasyRefreshController();

  @override
  void initState() {
    super.initState();
    controller.fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<PictureListController>(
        init: controller,
        builder: (controller) {
          return EasyRefresh(
            onRefresh: () async {
              await controller.easyRefresh();

              final isFinish = controller.checkIsFinish();

              refreshController.finishLoad(
                  isFinish ? IndicatorResult.noMore : IndicatorResult.success,
                  true);
            },
            onLoad: () async {
              await controller.easyLoadMore();
              final isFinish = controller.checkIsFinish();
              refreshController.finishLoad(
                  isFinish ? IndicatorResult.noMore : IndicatorResult.success,
                  true);
            },
            controller: refreshController,
            child: MasonryGridView.builder(
              gridDelegate:
                  const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 6.w,
              itemCount: controller.pictureList.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return PictureCell(picture: controller.pictureList[index]);
              },
            ).marginOnly(top: 9.w),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }
}
