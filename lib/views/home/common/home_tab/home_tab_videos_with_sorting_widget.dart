import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/app_bar/fixed_height_sliver_app_bar.dart';
import '../../../../components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_videos_with_sorting_controller.dart';

abstract class HomeTabVideosWithSortingWidget extends HomeTabBaseWidget {
  const HomeTabVideosWithSortingWidget(
      {super.key, required super.controllerTag});

  HomeTabVideosWithSortingController get controller;

  Widget _buildLayout(HomeTabVideosWithSortingController _) {
    return Row(
      children: [
        Obx(
          () => Image.asset(
            _.videoLayout.value == VideoLayout.small
                ? Assets.homeLayoutBig
                : Assets.homeLayoutSmall,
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
        ),
      ],
    ).onTap(_.onTapLayout);
  }

  Widget _buildSliverTabBarRow(HomeTabVideosWithSortingController _) {
    if (_.classify.inHome) {
      return _buildSliverTabBarRowInHome(_);
    } else if (_.classify.inAnime) {
      return _buildSliverTabBarRowInAnime(_);
    } else {
      return const SizedBox.shrink().sliver;
    }
  }

  Widget _buildSliverTabBarRowInAnime(HomeTabVideosWithSortingController _) {
    return FixedHeightSliverAppBar(
      height: 48.w,
      pinned: true,
      child: Center(
        child: Container(
          color: Styles.color.whithBg,
          width: 372.w,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: HomeTabVideosWithSortingController.sortTabs
                .mapIndexed(
                  (i, e) => Obx(
                    () {
                      final selected = _.isCurrentIndex(i);
                      return EasyButton(
                        e,
                        width: 115.w,
                        height: 30.w,
                        borderRadius: Styles.borderRadius.xs,
                        backgroundColor: selected
                            ? Styles.color.primaryLight
                            : const Color(0xffefefef),
                        textStyle: TextStyle(
                          color: selected
                              ? Styles.color.whiteText
                              : Styles.color.greyBlackText,
                          fontSize: Styles.fontSize.sm,
                        ),
                        onTap: () {
                          // 这里不是真的TabBar - -!
                          _.tabController.index = i;
                        },
                      );
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildSliverTabBarRowInHome(HomeTabVideosWithSortingController _) {
    final tabs = HomeTabVideosWithSortingController.sortTabs
        .map((e) => Tab(text: e))
        .toList();

    return SizedBox(
      height: 50.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            child: TabBar(
              tabs: tabs,
              controller: _.tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              padding: EdgeInsets.zero,
              indicator: EasyFixedIndicator(
                color: Styles.color.primary,
                width: 10.w,
                height: 3.w,
              ),
              labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
              indicatorPadding: EdgeInsets.only(bottom: 6.w),
              dividerHeight: 0,
              labelColor: Styles.color.primary,
              labelStyle: TextStyle(
                color: Styles.color.primary,
                fontSize: Styles.fontSize.sm,
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelColor: Styles.color.greyWhiteText,
              unselectedLabelStyle: TextStyle(
                fontSize: Styles.fontSize.sm,
              ),
            ),
          ),
          _buildLayout(_),
        ],
      ),
    ).sliver;
  }

  Widget _buildSliverVideos(HomeTabVideosWithSortingController _) {
    return Obx(() {
      final videos = _.getCurrentData<VideoBaseModel>();
      const place = AdPlaceNameEnum.VIDEO_LIST_HORIZON;
      final interval = AdUtils.interval(place);
      if (_.classify.inHome) {
        final small = _.videoLayout.value == VideoLayout.small;
        return HeightedGridView.sliver(
          crossAxisCount: small ? 2 : 1,
          itemCount: AdUtils.withAdLength(videos.length, interval: interval),
          itemBuilder: (_, index) {
            final model = AdUtils.modelByBuildIndex(index,
                models: videos, interval: interval, place: place);
            return small
                ? VideoBaseOrAdCell.small(model)
                : VideoBaseOrAdCell.big(model);
          },
          rowSepratorBuilder: (context, index) => SizedBox(height: 12.w),
          rowCrossAxisAlignment: CrossAxisAlignment.start,
          noData: _.currentDataInited,
        );
      } else if (_.classify.inAnime) {
        final videoType = _.classify.videoType;
        if (videoType == CliassifyVideoTypeEnum.vertical) {
          return HeightedGridView.sliver(
            crossAxisCount: 3,
            itemCount: AdUtils.withAdLength(videos.length, interval: interval),
            itemBuilder: (_, index) {
              final model = AdUtils.modelByBuildIndex(index,
                  models: videos, interval: interval, place: place);
              return VideoBaseOrAdCell.smallVertical(model);
            },
            rowSepratorBuilder: (context, index) => SizedBox(height: 12.w),
            rowCrossAxisAlignment: CrossAxisAlignment.start,
            rowMainAxisAlignment: MainAxisAlignment.start,
            columnSpacing: 7.w,
            noData: _.currentDataInited,
          );
        } else {
          return HeightedGridView.sliver(
            crossAxisCount: 2,
            itemCount: AdUtils.withAdLength(videos.length, interval: interval),
            itemBuilder: (_, index) {
              final model = AdUtils.modelByBuildIndex(index,
                  models: videos, interval: interval, place: place);
              return VideoBaseOrAdCell.small(model);
            },
            rowSepratorBuilder: (context, index) => SizedBox(height: 12.w),
            noData: _.currentDataInited,
            rowCrossAxisAlignment: CrossAxisAlignment.start,
          );
        }
      } else {
        return const SizedBox.shrink().sliver;
      }
    });
  }

  List<Widget> headSilversBuilder(BuildContext context);

  Widget _buildBody(
      BuildContext context, HomeTabVideosWithSortingController _) {
    final List<Widget> children = [];

    children.add(const AdBanner.index().sliver);
    children.addAll(headSilversBuilder(context));
    children.add(_buildSliverTabBarRow(_));
    children.add(_buildSliverVideos(_));

    return BaseRefreshShareTabWidget(
      _,
      enableScorllController: true,
      child: CustomScrollView(
        controller: _.scrollController,
        slivers: children,
      ),
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) => _buildBody(context, controller);
}
