import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/short_widget/video_cover_mark_cell.dart';
import 'package:mitao_app/components/short_widget/video_duration_cell.dart';
import 'package:mitao_app/components/short_widget/video_play_count_cell.dart';
import 'package:mitao_app/components/short_widget/video_type_banner.dart';
import 'package:mitao_app/model/axis_cover.dart';
import 'package:mitao_app/model/video_actress_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../utils/extension.dart';
import '../../../routes/routes.dart';

class ContentActressVideoBaseCell extends StatelessWidget {
  final VideoActressModel model;
  final double width;
  final double imageHeight;
  final BorderRadius? borderRadius;
  final double? titleHeight;
  final double? titleFontSize;
  final double shadowRowHeight; // 次数和时长的高度

  ContentActressVideoBaseCell.small(this.model, {super.key})
      : width = 182.w,
        imageHeight = 104.w,
        borderRadius = Styles.borderRadius.m,
        titleHeight = 34.w,
        titleFontSize = Styles.fontSize.s,
        shadowRowHeight = 20.w;

  ContentActressVideoBaseCell.big(this.model, {super.key})
      : width = double.infinity,
        imageHeight = 186.w,
        borderRadius = Styles.borderRadius.m,
        titleHeight = 34.w,
        titleFontSize = Styles.fontSize.s,
        shadowRowHeight = 26.w;

  Widget _buildVideoType() => VideoTypeBanner(
        videoType: model.videoType,
        price: model.price,
      );

  Widget _buildTopLeft() {
    return VideoCoverMarkCell(mark: model.coverImgMark);
  }

  Widget _buildPlayCount() => VideoPlayCountCell(playCount: model.fakeWatchNum);

  Widget _buildDuration() => VideoDurationCell(playTime: model.playTime);

  Widget _buildCover() => ImageView(
        src: model.cover,
        width: double.infinity,
        height: imageHeight,
        fit: BoxFit.cover,
        axis: CoverImgAxis.horizontal,
        borderRadius: borderRadius,
      );

  Widget _buildTitle() {
    return SizedBox(
      width: width,
      height: titleHeight,
      child: Text(
        model.title,
        maxLines: 2,
        style: TextStyle(
          fontSize: Styles.fontSize.s,
          overflow: TextOverflow.ellipsis,
        ).copyWith(fontSize: titleFontSize),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    stack.add(Positioned.fill(
        child: Align(
      alignment: Alignment.topRight,
      child: _buildVideoType(),
    )));
    stack.add(Positioned.fill(
        child: Align(
      alignment: Alignment.topLeft,
      child: _buildTopLeft(),
    )));
    stack.add(
      Positioned.fill(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: shadowRowHeight,
            clipBehavior: Clip.hardEdge,
            padding: EdgeInsets.symmetric(horizontal: 6.w),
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
          ),
        ),
      ),
    );

    return Container(
      width: width,
      decoration: BoxDecoration(borderRadius: borderRadius),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(children: stack)
              .onTap(() => Get.toPlayVideo(videoId: model.videoId)),
          SizedBox(height: 8.w),
          _buildTitle(),
        ],
      ),
    );
  }
}
