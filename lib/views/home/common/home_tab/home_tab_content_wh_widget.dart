import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/components/divider/default_divider.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/content/content_actress_station_cell.dart';
import '../../../../model/content_model.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_content_wh_controller.dart';

class HomeTabContentWhWidget extends HomeTabBaseWidget {
  const HomeTabContentWhWidget({super.key, required super.controllerTag});

  Widget _buildSliverStations(HomeTabContentWhController _) {
    return Obx(() {
      final stations = _.data
          .map(
            (e) => ContentActressStationModel(
              ContentActressStationType.video5,
              content: e,
            ),
          )
          .toList();
      if (_.contentPortraitList.isNotEmpty) {
        stations.insertOrAdd(
          2,
          ContentActressStationModel(
            ContentActressStationType.portraitBlock,
            portraitBlock: ContentActressPortraitBlockModel(
                title: '人气网黄', portraitList: _.contentPortraitList),
          ),
        );
      }
      return NoDataSliverList.separated(
        itemCount: stations.length,
        itemBuilder: (ctx, i) {
          return ContentActressStationCell(
            stations[i],
            padding: EdgeInsets.only(right: 14.w),
          );
        },
        separatorBuilder: (ctx, i) => SizedBox(height: 18.w),
        noData: _.dataInited,
      );
    });
  }

  Widget _buildBody(HomeTabContentWhController _, ScrollPhysics physics) {
    return CustomScrollView(
      physics: physics,
      slivers: [
        const AdBanner.index().baseMarginR.sliver,
        DefaultDivider(marginVertical: 18.w).baseMarginR.sliver,
        _buildSliverStations(_),
      ],
    ).baseMarginLt;
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<HomeTabContentWhController>(tag: controllerTag);
    return BaseRefreshSimpleWidget.builder(
      _,
      childBuilder: (context, physics) => _buildBody(_, physics),
    );
  }
}
