import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/assets.dart';
import '../../../assets/styles.dart';
import '../../../model/station_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../../../views/main/controllers/anime_tab_controller.dart';
import '../../../views/main/controllers/home_tab_controller.dart';
import '../../divider/default_divider.dart';
import '../../easy_button.dart';
import '../../get_builder.dart';
import '../blogger_video_collection_cell.dart';
import '../content/content_actress_circle_portrait_cell.dart';
import '../episode_video_base_cell.dart';
import '../video_base_cell.dart';
import 'station_base_cell_controller.dart';

class StationBaseCell extends StatelessWidget {
  final StationBaseCellController controller;
  // 整体padding
  final EdgeInsets? padding;
  // 中间的部分是否不受整体padding的影响
  final bool? bodyNoPadding;
  final ClassifyMark classifyMark;

  StationBaseCell({
    super.key,
    required StationModel station,
    this.padding,
    this.bodyNoPadding,
    required this.classifyMark,
  }) : controller = StationBaseCellController(station);

  Widget _buildTitle(StationBaseCellController _) {
    return Text(
      _.station.stationName,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: Styles.fontSize.lm,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildTitleRow(StationBaseCellController _, bool rightArrow) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildTitle(_),
        rightArrow
            ? SizedBox(
                width: 20.w, // 增大点击区域
                child: Center(
                  child: Image.asset(
                    Assets.iconRightArrow,
                    width: 7.w,
                    height: 14.w,
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ],
    ).onOpaqueTap(() {
      if (_.station.jumpClassifyId > 0) {
        if (classifyMark == ClassifyMarkEnum.home) {
          Get.find<HomeTabController>().toClassifyIdTab(
            _.station.jumpClassifyId,
          );
        } else if (classifyMark == ClassifyMarkEnum.anime) {
          Get.find<AnimeTabController>().toClassifyIdTab(
            _.station.jumpClassifyId,
          );
        }
        return;
      }
      if (!rightArrow) return;
      if (_.station.isContentAvPortrait) {
        Get.toNamed(Routes.contentToday);
      } else if (_.station.isContentWhPortrait) {
        Get.toNamed(Routes.contentWh);
      } else if (_.station.isEpisodeVideo) {
        Get.toEpisode();
      } else if (_.station.isDouYinVertical) {
        if (_.station.videoList.isEmpty) return;
        Get.toShortVideoPlay(_.station.videoList);
      } else {
        Get.toStationDetail(_.station);
      }
    });
  }

  Widget _buildDouYinVideoList(StationBaseCellController _) {
    final videos = _.station.videoList;
    if (videos.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 276.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: videos.length,
        itemBuilder: (ctx, i) => VideoBaseCell.douYinVertical(
          video: videos[i],
          onTap: () => Get.toShortVideoPlay(
            videos,
            initVideoId: videos[i].videoId,
          ),
        ),
        separatorBuilder: (ctx, i) => SizedBox(width: 7.w),
      ),
    );
  }

  Widget _buildContentPortraitList(StationBaseCellController _) {
    return SizedBox(
      height: 93.w,
      width: double.infinity,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _.station.contentList.length,
        itemBuilder: (ctx, i) =>
            ContentActressCirclePortraitCell(_.station.contentList[i]),
        separatorBuilder: (ctx, i) => SizedBox(width: 16.w),
      ),
    );
  }

  Widget _buildEpisodeVideo(StationBaseCellController _) {
    if (!_.station.isEpisodeVideo) return const SizedBox.shrink();
    final episodeVideos = _.station.episodeVideos;
    return SizedBox(
      height: 194.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: episodeVideos.length,
        itemBuilder: (ctx, i) => EpisodeBaseCell.smallVertical(
          episodeVideos[i],
          onTap: () => Get.toEpisode(episodeVideos[i].id),
        ),
        separatorBuilder: (ctx, i) => SizedBox(width: 7.w),
      ),
    );
  }

  Widget _buildVideoCollection(StationBaseCellController _) {
    if (!_.station.isVideoCollection) return const SizedBox.shrink();
    final videoCollection = _.station.videoCollection;
    return SizedBox(
      height: 100.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: videoCollection.length,
        itemBuilder: (ctx, i) =>
            BloggerVideoCollectionCell.station(videoCollection[i]),
        separatorBuilder: (ctx, i) => SizedBox(width: 7.w),
      ),
    );
  }

  Widget _buildVideoList(StationBaseCellController _) {
    final children = <Widget>[];
    final stationType = _.station.type;

    final videos = [..._.data]; // 有的要删除，这里复制一份
    if (stationType == StationTypeEnum.h2WithHead ||
        stationType == StationTypeEnum.h2 ||
        stationType == StationTypeEnum.interestTag ||
        stationType == StationTypeEnum.h2_3 ||
        stationType == StationTypeEnum.h2WithRank) {
      if (stationType == StationTypeEnum.h2WithHead ||
          stationType == StationTypeEnum.interestTag) {
        final first = videos.firstOrNull;
        if (first != null) {
          children.add(VideoBaseCell.big(video: first.video));
          videos.removeAt(0);
        }
      }
      bool isRank = _.station.isRank;
      final slices = videos.slices(2).toList();
      for (final slice in slices) {
        children.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: slice
                .map(
                  (e) => VideoBaseCell.small(
                    video: e.video,
                    rank: isRank ? e.rank : null,
                  ),
                )
                .toList(),
          ),
        );
      }
    } else if (stationType == StationTypeEnum.v3) {
      final slices = videos.slices(3).toList();
      for (final slice in slices) {
        children.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: slice
                .map((e) => VideoBaseCell.smallVertical(video: e.video))
                .toList(),
          ),
        );
      }
    }

    return Column(children: children.joinHeight(10.w));
  }

  Widget _buildButtons(StationBaseCellController _) {
    final buttonTextStyle = TextStyle(
      fontSize: Styles.fontSize.sm,
    );
    final buttonWidth = 148.w;
    final buttonBorderRadius = Styles.borderRaidus.xxl;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        EasyButton.child(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(Assets.iconPlayCircle, width: 19.w, height: 19.w),
              SizedBox(width: 11.w),
              Text('更多影片', style: buttonTextStyle),
            ],
          ),
          width: buttonWidth,
          height: 38.w,
          backgroundColor: Styles.color.lightBgColor,
          borderRadius: buttonBorderRadius,
          onTap: _.onTapMore,
        ),
        EasyButton.child(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(Assets.iconHuan, width: 19.w, height: 19.w),
              SizedBox(width: 11.w),
              Text('换一换', style: buttonTextStyle),
            ],
          ),
          width: buttonWidth,
          height: 38.w,
          borderColor: Styles.color.greyWhiteText,
          borderRadius: buttonBorderRadius,
          onTap: _.onTapChange,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LocalGetBuilder<StationBaseCellController>(
      init: controller,
      builder: (_) {
        final p = padding ?? EdgeInsets.zero;
        if (_.station.isContentAvPortrait || _.station.isContentWhPortrait) {
          return Column(
            children: [
              Padding(padding: p, child: _buildTitleRow(_, true)),
              SizedBox(height: 14.w),
              Padding(
                padding: (bodyNoPadding ?? _.defaultBodyNoPadding)
                    ? EdgeInsets.zero
                    : p,
                child: _buildContentPortraitList(_),
              ),
              SizedBox(height: 20.w),
              Padding(padding: p, child: const DefaultDivider()),
            ],
          );
        } else if (_.station.isEpisodeVideo) {
          return Column(
            children: [
              Padding(padding: p, child: _buildTitleRow(_, true)),
              SizedBox(height: 14.w),
              Padding(
                padding: (bodyNoPadding ?? _.defaultBodyNoPadding)
                    ? EdgeInsets.zero
                    : p,
                child: _buildEpisodeVideo(_),
              ),
            ],
          );
        } else if (_.station.isVideoCollection) {
          return Column(
            children: [
              Padding(padding: p, child: _buildTitleRow(_, false)),
              SizedBox(height: 14.w),
              Padding(
                padding: (bodyNoPadding ?? _.defaultBodyNoPadding)
                    ? EdgeInsets.zero
                    : p,
                child: _buildVideoCollection(_),
              ),
            ],
          );
        } else if (_.station.isDouYinVertical) {
          return Column(
            children: [
              Padding(padding: p, child: _buildTitleRow(_, true)),
              SizedBox(height: 14.w),
              Padding(
                padding: (bodyNoPadding ?? _.defaultBodyNoPadding)
                    ? EdgeInsets.zero
                    : p,
                child: _buildDouYinVideoList(_),
              ),
            ],
          );
        } else {
          // video
          final isRank = _.station.isRank;
          return Column(
            children: [
              Padding(padding: p, child: _buildTitleRow(_, true)),
              SizedBox(height: 12.w),
              Padding(
                padding: (bodyNoPadding ?? _.defaultBodyNoPadding)
                    ? EdgeInsets.zero
                    : p,
                child: _buildVideoList(_),
              ),
              if (!isRank) ...[
                SizedBox(height: 16.w),
                Padding(
                  padding: p,
                  child: _buildButtons(_).paddingSymmetric(horizontal: 17.w),
                ),
              ]
            ],
          );
        }
      },
    );
  }
}
