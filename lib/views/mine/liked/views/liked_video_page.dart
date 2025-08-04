/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 09:02:43
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-16 21:08:36
 * @FilePath: /mitao_app/lib/src/views/mine/favorite/views/favorite_video_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/components/short_widget/video_base_cell.dart';
import 'package:mitao_app/model/video_base_model.dart';
import 'package:mitao_app/views/mine/liked/views/liked_video_controller.dart';

class LikedVideoPage extends StatelessWidget {
  const LikedVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LikedVideoController>(
        init: LikedVideoController(),
        builder: (logic) {
      return KeepAliveWrapper(
        child: EasyRefresh(
          onRefresh: () => logic.pagingController.refresh(),
          child: PagedGridView(
            showNewPageProgressIndicatorAsGridChild: false,
            showNewPageErrorIndicatorAsGridChild: false,
            showNoMoreItemsIndicatorAsGridChild: false,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
            pagingController: logic.pagingController,
            builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
                noMoreItemsIndicatorBuilder: (_) {
                  return const NoMore();
                }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return VideoBaseCell.small(video: value);
            }),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: 14.w,
                crossAxisSpacing: 8.w,
                crossAxisCount: 2,
                childAspectRatio: 182 / 146),
          ),
        ),
      );
    });
  }
}
