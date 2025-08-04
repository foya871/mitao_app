import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/views/player/views/comment_list.dart';
import 'package:scrollview_observer/scrollview_observer.dart';

import '../../../assets/assets.dart';
import '../../../assets/styles.dart';
import '../../../components/ImageView.dart';
import '../../../components/app_bar/fixed_height_sliver_app_bar.dart';
import '../../../components/base_page/base_error_widget.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/short_widget/episode_video_base_cell.dart';
import '../../../components/short_widget/episode_video_detail_cell.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../utils/extension.dart';
import '../controllers/anime_episode_page_controller.dart';

class AnimeEpisodePage extends GetView<AnimeEpisodePageController> {
  const AnimeEpisodePage({super.key});

  Widget _buildCover() {
    return ImageView(
      src: controller.episode.cover,
      height: 200.w,
    );
  }

  Widget _buildSwitchMonth() {
    final style = TextStyle(fontSize: Styles.fontSize.sm);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        controller.episode.beforeRecordTime.isNotEmpty
            ? Row(
                children: [
                  Image.asset(Assets.animeLastMonth, width: 16.w, height: 16.w),
                  SizedBox(width: 5.w),
                  Text('${controller.episode.beforeRecordTimeText}新番表',
                      style: style),
                ],
              ).onTap(() => controller.onTapMonthChange(true))
            : const SizedBox.shrink(),
        controller.episode.afterRecordTime.isNotEmpty
            ? Row(
                children: [
                  Text('${controller.episode.afterRecordTimeText}新番表',
                      style: style),
                  SizedBox(width: 5.w),
                  Image.asset(Assets.animeNextMonth, width: 16.w, height: 16.w),
                ],
              ).onTap(() => controller.onTapMonthChange(false))
            : const SizedBox.shrink(),
      ],
    );
  }

  Widget _buildTitleAndDesc() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          controller.episode.title,
          style: TextStyle(
            fontSize: Styles.fontSize.l,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 5.w),
        Text(
          controller.episode.desc,
          style: TextStyle(
            fontSize: Styles.fontSize.s,
            color: Styles.color.greyBlackText,
          ),
        ),
      ],
    );
  }

  Widget _buildVideoShortList() {
    final videos = controller.episode.preVideo;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '本月',
          style: TextStyle(
            fontSize: Styles.fontSize.s,
            color: Styles.color.greyBlackText,
          ),
        ),
        SizedBox(height: 2.w),
        Text(
          '新番导览',
          style: TextStyle(
            fontSize: Styles.fontSize.lm,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 13.w),
        SizedBox(
          height: 195.w,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: videos.length,
            itemBuilder: (ctx, i) => EpisodeBaseCell.smallVertical(
              videos[i],
              onTap: () => controller.onJumpDetail(i),
            ),
            separatorBuilder: (ctx, i) => SizedBox(width: 7.w),
          ),
        )
      ],
    );
  }

  List<Widget> _buildVideoDetailList() {
    final vidoes = controller.episode.preVideo;
    return <Widget>[
      Text(
        '介绍',
        style: TextStyle(fontSize: Styles.fontSize.s),
      ).paddingHorizontal(14.w).sliver,
      SizedBox(height: 2.w).sliver,
      Text(
        '新番资讯',
        style: TextStyle(
          fontSize: Styles.fontSize.lm,
          fontWeight: FontWeight.bold,
        ),
      ).paddingHorizontal(14.w).sliver,
      SizedBox(height: 12.w).sliver,
      SliverList.separated(
        key: controller.episodeDetailSliverListKey,
        itemCount: vidoes.length,
        itemBuilder: (ctx, i) => EpisodeDetailCell(
          vidoes[i],
          padding: EdgeInsets.only(right: 14.w),
        ),
        separatorBuilder: (ctx, i) => SizedBox(height: 30.w),
      ).sliverPaddingLeft(14.w)
    ];
  }

  Widget _buildSliverTabBar() {
    final tabs = AnimeEpisodePageController.tabs
        .mapIndexed(
          (i, e) => Tab(
            child: Obx(() {
              Widget child = Text(e);
              if (i == AnimeEpisodePageController.commentTabIndex) {
                child = Row(
                  children: [
                    child,
                    SizedBox(width: 4.w),
                    Container(
                      height: 16.w,
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      decoration: BoxDecoration(
                        color: Styles.color.primaryLight,
                        borderRadius: Styles.borderRadius.m,
                      ),
                      child: Center(
                        child: Text(
                          '${controller.episode.commentNum}',
                          style: TextStyle(
                            color: Styles.color.whiteText,
                            fontSize: Styles.fontSize.xs,
                          ),
                        ),
                      ),
                    )
                  ],
                );
              }
              return Container(
                height: 35.w,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                        color: controller.tabIndex.value == i
                            ? Styles.color.primaryLight
                            : Styles.color.dustGrayText,
                        width: 4.w),
                  ),
                ),
                child: Center(child: child),
              );
            }),
          ),
        )
        .toList();

    return FixedHeightSliverAppBar(
      height: 50.w,
      alignment: Alignment.centerLeft,
      child: TabBar(
        tabs: tabs,
        controller: controller.tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        padding: EdgeInsets.zero,
        indicatorColor: Colors.transparent,
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        dividerHeight: 0,
        labelStyle: TextStyle(
          color: Styles.color.primaryText,
          fontSize: Styles.fontSize.sm,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelColor: Styles.color.greyWhiteText,
        unselectedLabelStyle: TextStyle(
          fontSize: Styles.fontSize.sm,
        ),
      ),
    );
  }

  Widget _buildTabBarViewRelateVideos() {
    return Obx(
      () => HeightedGridView(
        crossAxisCount: 3,
        itemCount: controller.relateVidoes.length,
        itemBuilder: (ctx, i) => VideoBaseCell.smallVertical(
          video: controller.relateVidoes[i],
        ),
        noData: false,
      ),
    );
  }

  Widget _buildTabBarViewComments() {
    return PlayCommentList(
      type: CommentTypeEnumValue.esploid,
      episodeId: controller.episode.episodeId,
    );
  }

  Widget _buildTabBarView(BuildContext context) {
    return MediaQuery.removePadding(
      removeTop: true,
      context: context,
      child: TabBarView(
        controller: controller.tabController,
        children: [
          _buildTabBarViewComments().keepAlive,
          _buildTabBarViewRelateVideos().keepAlive,
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SliverViewObserver(
      controller: controller.observeController,
      sliverContexts: () {
        return [
          if (controller.detailSliverListCtx != null)
            controller.detailSliverListCtx!
        ];
      },
      child: NestedScrollView(
        controller: controller.scrollController,
        headerSliverBuilder: (context, bodyIsScrolled) {
          return <Widget>[
            _buildCover().sliver,
            SizedBox(height: 20.w).sliver,
            _buildSwitchMonth().paddingHorizontal(14.w).sliver,
            SizedBox(height: 12.w).sliver,
            _buildTitleAndDesc().paddingHorizontal(14.w).sliver,
            SizedBox(height: 20.w).sliver,
            _buildVideoShortList().paddingLeft(14.w).sliver,
            SizedBox(height: 20.w).sliver,
            ..._buildVideoDetailList(),
            SizedBox(height: 16.w).sliver,
            _buildSliverTabBar(),
          ];
        },
        body: _buildTabBarView(context).baseMarginHorizontal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: controller.obx(
        (state) => _buildBody(context),
        onLoading: const BaseLoadingWidget(),
        onError: (_) => BaseErrorWidget(
          onTap: () => controller.fetchEpisode(),
        ),
      ),
    );
  }
}
