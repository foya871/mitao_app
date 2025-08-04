import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/divider/default_divider.dart';

import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/blogger_video_collection_cell.dart';
import 'home_tab_videos_with_sorting_collections_controller.dart';
import 'home_tab_videos_with_sorting_widget.dart';
import '../../../../utils/extension.dart';

class HomeTabVideosWithSortingCollectionsWidget
    extends HomeTabVideosWithSortingWidget {
  const HomeTabVideosWithSortingCollectionsWidget(
      {super.key, required super.controllerTag});

  @override
  HomeTabVideosWithSortingCollectionsController get controller =>
      Get.find<HomeTabVideosWithSortingCollectionsController>(
          tag: controllerTag);

  @override
  List<Widget> headSilversBuilder(BuildContext context) {
    return [
      Obx(() {
        final cols = controller.collections;
        if (cols.isEmpty) {
          return const SizedBox.shrink().sliver;
        }
        return SizedBox(height: 14.w).sliver;
      }),
      Obx(() {
        final cols = controller.collections;
        return HeightedGridView.sliver(
          crossAxisCount: 4,
          itemCount: cols.length,
          itemBuilder: (ctx, i) => BloggerVideoCollectionCell.tag(cols[i]),
          rowSepratorBuilder: (context, index) => SizedBox(height: 8.w),
          rowMainAxisAlignment: MainAxisAlignment.start,
          columnSpacing: 8.w,
          noData: false,
        );
      }),
      Obx(() {
        final cols = controller.collections;
        if (cols.isNotEmpty) {
          return DefaultDivider(marginVertical: 14.w).sliver;
        }
        return const SizedBox.shrink().sliver;
      })
    ];
  }
}
