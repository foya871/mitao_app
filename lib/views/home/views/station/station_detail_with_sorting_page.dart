import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../../components/divider/default_divider.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/back_to_top/floating_back_to_top_scaffold.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../../controllers/station/station_detail_with_sorting_page_controller.dart';

class StationDetailWithSortingPage
    extends GetView<StationDetailWithSortingPageController> {
  const StationDetailWithSortingPage({super.key});

  AppBar _buildAppBar() => AppBar(title: Text(controller.station.stationName));

  Widget _buildTabBar(bool fill) {
    final _ = Get.find<StationDetailWithSortingPageController>();
    return TabBar(
      isScrollable: fill ? false : true,
      tabAlignment: fill ? TabAlignment.fill : TabAlignment.start,
      labelColor: COLOR.hexColor('#D8201D'),
      unselectedLabelColor: COLOR.hexColor('#666666'),
      labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
      unselectedLabelStyle:
          TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
      dividerColor: Colors.transparent,
      indicator: EasyFixedIndicator(
        color: COLOR.hexColor('D8201D'),
        width: 10.w,
        height: 3.w,
      ),
      indicatorPadding: EdgeInsets.only(bottom: -3.w),
      padding: EdgeInsets.only(top: 5.w),
      indicatorColor: COLOR.hexColor('D8201D'),
      labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
      dividerHeight: 0,
      tabs: StationDetailWithSortingPageController.sortTypeTabs
          .map((e) => Text(e.item1))
          .toList(),
    );
  }

  Widget _buildLayout() {
    return Row(
      children: [
        Obx(
          () => Image.asset(
            controller.videoLayout.value == VideoLayout.small
                ? Assets.homeLayoutSmall
                : Assets.homeLayoutBig,
            width: 12.w,
            height: 11.w,
          ),
        ),
        SizedBox(width: 4.w),
        Text(
          '切换',
          style: TextStyle(
            color: Styles.color.greyBlackText,
            fontSize: Styles.fontSize.s,
          ),
        )
      ],
    ).onTap(controller.onTapLayout);
  }

  Widget _buildTabBarRow() {
    final station = controller.station;
    if (station.detailStyle == StationDetailStyle.v3) {
      return _buildTabBar(true);
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 280.w,
            child: _buildTabBar(false),
          ),
          _buildLayout(),
        ],
      );
    }
  }

  Widget _buildTabView(int index) {
    final station = controller.station;
    final detailStyle = station.detailStyle;
    final tabKey = BaseRefreshTabIndexKey(index);
    return BaseRefreshTabWidget(
      controller,
      tabKey: tabKey,
      enableScorllController: true,
      child: FloatingBackToTopScaffold(
        scrollController: controller.getScrollController(tabKey),
        body: Obx(() {
          final data = controller.getData<VideoBaseModel>(tabKey);
          final layout = controller.videoLayout.value;
          final scrollController = controller.getScrollController(tabKey);
          if (detailStyle == StationDetailStyle.v3) {
            const place = AdPlaceNameEnum.VIDEO_LIST_VERTICAL;
            final interval = AdUtils.interval(place);
            return HeightedGridView(
              crossAxisCount: 3,
              scrollController: scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              rowMainAxisAlignment: MainAxisAlignment.start,
              rowCrossAxisAlignment: CrossAxisAlignment.start,
              itemCount: AdUtils.withAdLength(data.length, interval: interval),
              itemBuilder: (_, videoIndex) => VideoBaseOrAdCell.smallVertical(
                AdUtils.modelByBuildIndex(
                  videoIndex,
                  models: data,
                  interval: interval,
                  place: place,
                ),
              ),
              noData: controller.dataInited(tabKey),
              rowSepratorBuilder: (ctx, index) => SizedBox(height: 14.w),
              columnSpacing: 7.w,
            );
          } else {
            const place = AdPlaceNameEnum.VIDEO_LIST_HORIZON;
            final interval = AdUtils.interval(place);

            return HeightedGridView(
              scrollController: scrollController,
              crossAxisCount: layout == VideoLayout.small ? 2 : 1,
              rowCrossAxisAlignment: CrossAxisAlignment.start,
              itemCount: AdUtils.withAdLength(data.length, interval: interval),
              itemBuilder: (_, videoIndex) => layout == VideoLayout.small
                  ? VideoBaseOrAdCell.small(
                      AdUtils.modelByBuildIndex(
                        videoIndex,
                        models: data,
                        interval: interval,
                        place: place,
                      ),
                    )
                  : VideoBaseOrAdCell.big(
                      AdUtils.modelByBuildIndex(
                        videoIndex,
                        models: data,
                        interval: interval,
                        place: place,
                      ),
                    ),
              noData: controller.dataInited(tabKey),
              rowSepratorBuilder: (ctx, index) => SizedBox(height: 14.w),
            );
          }
        }),
      ),
    );
  }

  Widget _buildTabViews() {
    return TabBarView(
      children: StationDetailWithSortingPageController.sortTypeTabs
          .mapIndexed(
            (index, _) => _buildTabView(index).keepAlive,
          )
          .toList(),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        const DefaultDivider(),
        Expanded(
          child: Column(
            children: [
              SizedBox(height: 8.w),
              _buildTabBarRow().marginOnly(left: 4.w, right: 14.w),
              SizedBox(height: 13.w),
              Expanded(child: _buildTabViews().baseMarginHorizontal),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: StationDetailWithSortingPageController.sortTypeTabs.length,
        initialIndex: StationDetailWithSortingPageController.defaultIndex,
        child: Scaffold(
          appBar: _buildAppBar(),
          body: _buildBody(),
        ),
      );
}
