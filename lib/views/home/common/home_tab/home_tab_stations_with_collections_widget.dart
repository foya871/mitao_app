import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/divider/default_divider.dart';

import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/blogger_video_collection_cell.dart';
import '../../../../utils/extension.dart';
import 'home_tab_stations_with_brush_widget.dart';
import 'home_tab_stations_with_collections_controller.dart';

class HomeTabStationsWithCollectionsWidget
    extends HomeTabStationsWithBrushWidget {
  const HomeTabStationsWithCollectionsWidget(
      {super.key, required super.controllerTag});

  @override
  HomeTabStationsWithCollectionsController get controller =>
      Get.find<HomeTabStationsWithCollectionsController>(tag: controllerTag);

  @override
  List<Widget> headSilversBuilder(BuildContext context) {
    return [
      Obx(
        () => HeightedGridView.sliver(
          crossAxisCount: 4,
          itemCount: controller.collections.length,
          itemBuilder: (ctx, i) =>
              BloggerVideoCollectionCell.tag(controller.collections[i]),
          rowSepratorBuilder: (context, index) => SizedBox(height: 8.w),
          rowMainAxisAlignment: MainAxisAlignment.start,
          columnSpacing: 8.w,
          noData: false,
        ),
      ).sliverPaddingLeft(14.w),
      DefaultDivider(marginHorizontal: 18.w, marginTop: 14.w).sliver,
    ];
  }
}
