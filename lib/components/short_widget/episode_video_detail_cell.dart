import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/model/axis_cover.dart';

import '../../assets/assets.dart';
import '../../assets/styles.dart';
import '../../model/episode/episode_models.dart';
import '../../utils/extension.dart';
import '../../utils/utils.dart';
import '../ImageView.dart';
import '../get_builder.dart';
import '../../routes/routes.dart';

class _Controller extends GetxController {
  bool descExpanded = false;

  void onToogleDescExpand() {
    descExpanded = !descExpanded;
    update();
  }
}

class EpisodeDetailCell extends StatelessWidget {
  final double width;
  final double imageHeight;
  final EpisodeVideoModel episodeVideo;
  final EdgeInsets? padding;
  final bool detailImgNoPadding;
  final CoverImgAxis coverAxis;

  EpisodeDetailCell(
    this.episodeVideo, {
    super.key,
    this.padding,
    this.detailImgNoPadding = true,
  })  : width = 119.w,
        imageHeight = 162.w,
        coverAxis = CoverImgAxis.vertical;

  Widget _buildCover() {
    return Stack(
      children: [
        ImageView(
          src: episodeVideo.coverByAxis(coverAxis),
          height: imageHeight,
          width: width,
          borderRadius: Styles.borderRadius.m,
          axis: coverAxis,
        ),
        Container(
          width: 61.w,
          height: 21.w,
          decoration: BoxDecoration(
            borderRadius: Styles.borderRadius.mLeftTop,
            color: Styles.color.whiteTextOpacityBg,
          ),
          child: Center(
            child: Text(
              episodeVideo.startTimeShortText,
              style: TextStyle(
                fontSize: Styles.fontSize.s,
                color: Styles.color.whiteText,
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildTitle() {
    return Text(
      episodeVideo.title,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: Styles.fontSize.m,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildStartTime() {
    return Text(
      '${episodeVideo.startTimeText} 上市',
      maxLines: 1,
      style: TextStyle(fontSize: Styles.fontSize.s),
    );
  }

  Widget _buildCoverRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCover(),
        SizedBox(width: 15.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (episodeVideo.video?.isNotEmpty == true)
              Image.asset(Assets.animeYgyx, width: 97.w, height: 33.w)
                  .onTap(() {
                final v = episodeVideo.video;
                if (v == null) return;
                Get.toComonVideoPlay(url: v.authedVideoUrl);
              }),
            SizedBox(height: 8.w),
            SizedBox(width: 236.w, child: _buildTitle()),
            SizedBox(height: 4.w),
            _buildStartTime(),
          ],
        )
      ],
    );
  }

  Widget _buildDesc(_Controller _) => LayoutBuilder(
        builder: (context, constraints) {
          final style = TextStyle(
            fontSize: Styles.fontSize.s,
            color: Styles.color.greyBlackText,
          );
          final lines = Utils.linesOfText(
            episodeVideo.desc,
            style: style,
            maxWidth: constraints.maxWidth,
          );
          if (lines <= 3) {
            return Text(episodeVideo.desc, style: style);
          } else {
            final expandStyle = TextStyle(
              fontSize: Styles.fontSize.s,
              fontWeight: FontWeight.bold,
            );
            int? maxLines;
            if (!_.descExpanded) {
              maxLines = 3;
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  episodeVideo.desc,
                  maxLines: maxLines,
                  style: style,
                ),
                SizedBox(height: 14.w),
                if (_.descExpanded)
                  Text(
                    '只展示部分资讯',
                    style: expandStyle,
                  ).onTap(_.onToogleDescExpand),
                if (!_.descExpanded)
                  Text(
                    '显示完整资讯',
                    style: expandStyle,
                  ).onTap(_.onToogleDescExpand),
              ],
            );
          }
        },
      );

  Widget _buildTags() {
    final tags = episodeVideo.tags
        .map(
          (e) => Container(
            height: 22.w,
            padding: EdgeInsets.symmetric(horizontal: 9.w),
            decoration: BoxDecoration(
              borderRadius: Styles.borderRadius.xs,
              color: Styles.color.episodeTagBg,
            ),
            child: Container(
              margin: EdgeInsets.only(top: 3.w), // 这里使用Center 会导致warp 使用最大宽度...
              child: Text(
                e,
                style: TextStyle(
                  color: Styles.color.episodeTagText,
                  fontSize: Styles.fontSize.s,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        )
        .toList();

    return Wrap(
      spacing: 8.w,
      runSpacing: 10.w,
      children: tags,
    );
  }

  Widget _buildDetailImgs() {
    return SizedBox(
      height: 78.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: episodeVideo.detailImg.length,
        itemBuilder: (ctx, i) => ImageView(
          src: episodeVideo.detailImg[i],
          width: 119.w,
          height: 78.w,
          borderRadius: Styles.borderRadius.m,
        ).onTap(
          () => Get.toImageViewer(episodeVideo.detailImg, currentIndex: i),
        ),
        separatorBuilder: (context, index) => SizedBox(width: 7.w),
      ),
    );
  }

  Widget _buildBody(_Controller _) {
    final p = padding ?? EdgeInsets.zero;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: p, child: _buildCoverRow()),
        SizedBox(height: 14.w),
        Padding(padding: p, child: _buildDesc(_)),
        SizedBox(height: 14.w),
        Padding(padding: p, child: _buildTags()),
        SizedBox(height: 14.w),
        Padding(
          padding: detailImgNoPadding ? EdgeInsets.zero : p,
          child: _buildDetailImgs(),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) => LocalGetBuilder(
        key: Key(episodeVideo.recordTime),
        init: _Controller(),
        builder: (_) => _buildBody(_),
      );
}
