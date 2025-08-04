import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_videos_by_latest_controller.dart';

class HomeTabVideosByLatestWidget extends HomeTabBaseWidget {
  const HomeTabVideosByLatestWidget({super.key, required super.controllerTag});

  Widget _buildBody(HomeTabVideosByLatestController _) {
    return CustomScrollView(
      slivers: [
        Obx(() {
          const place = AdPlaceNameEnum.VIDEO_LIST_HORIZON;
          final interval = AdUtils.interval(place);
          final models = _.data;
          return HeightedGridView.sliver(
            crossAxisCount: 2,
            itemCount: AdUtils.withAdLength(models.length, interval: interval),
            rowCrossAxisAlignment: CrossAxisAlignment.start,
            itemBuilder: (ctx, i) => VideoBaseOrAdCell.small(
              AdUtils.modelByBuildIndex(
                i,
                models: models,
                interval: interval,
                place: place,
              ),
            ),
            rowSepratorBuilder: (ctx, _) => SizedBox(height: 14.w),
            noData: _.dataInited,
          );
        }),
      ],
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<HomeTabVideosByLatestController>(tag: controllerTag);
    return BaseRefreshSimpleWidget(_, child: _buildBody(_));
  }
}
