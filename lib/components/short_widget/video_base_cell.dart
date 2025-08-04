import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/short_widget/video_rank_cell.dart';
import 'package:mitao_app/model/axis_cover.dart';

import '../../assets/styles.dart';
import '../../model/video_base_model.dart';
import '../../utils/extension.dart';
import '../ImageView.dart';
import 'video_cover_mark_cell.dart';
import 'video_duration_cell.dart';
import 'video_play_count_cell.dart';
import 'video_type_banner.dart';
import '../../routes/routes.dart';

class VideoBaseCell extends StatelessWidget {
  static final smallWidth = 182.w;
  static final smallImageHeight = 104.w;
  static final smallVerticalWidth = 119.w;
  static final smallVerticalImageHeight = 162.w;
  static final douYinVerticalWidth = 170.w;
  static final douYinVerticalImageHeight = 230.w;
  static const bigWidth = double.infinity;
  static final bigImageHeight = 209.w;

  final VideoBaseModel _video;
  final double? titleFontSize;
  final double? titleHeight;
  final int titleMaxLines;
  final BorderRadius? borderRadius;
  final double imageHeight;
  final double? width;
  final bool showTopLeftBanner; // 是否显示左上
  final bool showVideoTypeBanner; // 是否显示右上支付方式
  final CoverImgAxis coverAxis;
  final double shadowRowHeight; // 次数和时长的高度
  final VoidCallback? onTap;

  // rank
  final int? rank;

  //横版 一行两个，图片高度104，宽度182
  VideoBaseCell.small({
    super.key,
    required VideoBaseModel video,
    this.showTopLeftBanner = true,
    this.showVideoTypeBanner = true,
    this.rank,
    this.onTap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titleHeight = 34.w,
        titleMaxLines = 2,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = smallImageHeight,
        width = smallWidth,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 20.w;

  //竖版(小) 一行三个，图片高度162， 宽度119
  VideoBaseCell.smallVertical({
    super.key,
    required VideoBaseModel video,
    this.showTopLeftBanner = true,
    this.showVideoTypeBanner = true,
    this.rank,
    this.onTap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titleHeight = 34.w,
        borderRadius = Styles.borderRaidus.m,
        titleMaxLines = 2,
        imageHeight = smallVerticalImageHeight,
        width = smallVerticalWidth,
        coverAxis = CoverImgAxis.vertical,
        shadowRowHeight = 20.w;

  VideoBaseCell.douYinVertical({
    super.key,
    required VideoBaseModel video,
    this.showTopLeftBanner = true,
    this.showVideoTypeBanner = true,
    this.rank,
    this.onTap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titleHeight = 34.w,
        borderRadius = Styles.borderRaidus.m,
        titleMaxLines = 2,
        imageHeight = douYinVerticalImageHeight,
        width = douYinVerticalWidth,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 20.w;

  // 图片高度180 圆角，不显示操作行
  VideoBaseCell.big({
    super.key,
    required VideoBaseModel video,
    this.showTopLeftBanner = true,
    this.showVideoTypeBanner = true,
    imageHeight,
    this.rank,
    this.onTap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titleHeight = 17.w,
        titleMaxLines = 1,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = imageHeight ?? bigImageHeight,
        width = bigWidth,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 26.w;

  Widget _buildVideoType() => VideoTypeBanner(
        videoType: _video.videoType!,
        price: _video.price,
        showFree: true,
      );

  Widget _buildTopLeft() {
    if (rank == null) {
      return VideoCoverMarkCell(mark: _video.coverImgMark);
    } else {
      return VideoRankCell(rank: rank!);
    }
  }

  Widget _buildPlayCount() =>
      VideoPlayCountCell(playCount: _video.fakeWatchNum ?? 0);

  Widget _buildDuration() => VideoDurationCell(playTime: _video.playTime);

  Widget _buildCover() => ImageView(
        src: _video.coverByAxis(coverAxis),
        width: double.infinity,
        height: imageHeight,
        fit: BoxFit.cover,
        borderRadius: borderRadius,
        axis: coverAxis,
      );

  Widget _buildTitle() {
    return SizedBox(
      width: width,
      height: titleHeight,
      child: Text(
        _video.title ?? '',
        maxLines: titleMaxLines,
        style: TextStyle(
          fontSize: Styles.fontSize.s,
          overflow: TextOverflow.ellipsis,
          fontWeight: FontWeight.w400,
        ).copyWith(fontSize: titleFontSize),
      ),
    );
  }

  Widget _buildShadowRow() {
    return Container(
      height: shadowRowHeight,
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          image: Styles.gradient.gradientImage,
          borderRadius: Styles.borderRadius.mBottomLR),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildPlayCount(),
            _buildDuration(),
          ],
        ),
      ),
    );
  }

  Widget _buildForgeroundLayer() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 左上
            showTopLeftBanner ? _buildTopLeft() : const SizedBox.shrink(),
            showVideoTypeBanner ? _buildVideoType() : const SizedBox.shrink(),
          ],
        ),
        _buildShadowRow(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    stack.add(Positioned.fill(child: _buildForgeroundLayer()));

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(children: stack).onTap(
            onTap ?? () => Get.toPlayVideo(videoId: _video.videoId!),
          ),
          SizedBox(height: 8.w),
          _buildTitle(),
        ],
      ),
    );
  }
}
