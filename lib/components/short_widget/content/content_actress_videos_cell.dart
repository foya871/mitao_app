import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../model/content_model.dart';
import '../../../routes/routes.dart';
import '../../circle_image.dart';
import '../../easy_button.dart';
import '../video_actress_base_cell.dart';

class ContentActressVideosCell extends StatelessWidget {
  final ContentBaseModel model;
  final EdgeInsets? profilePadding;

  const ContentActressVideosCell(
      {super.key, required this.model, this.profilePadding});

  Widget _buildProfile() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleImage.network(
              model.headImg,
              size: 40.w,
            ),
            SizedBox(width: 5.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.contentName,
                  style: TextStyle(fontSize: Styles.fontSize.sm),
                ),
                Text(
                  '${model.videoNum}部影片',
                  style: TextStyle(
                    fontSize: Styles.fontSize.xs,
                    color: Styles.color.greyWhiteText,
                  ),
                ),
              ],
            )
          ],
        ),
        EasyButton(
          '进入详情',
          width: 68.w,
          height: 24.w,
          borderColor: Styles.color.greyWhiteText,
          textStyle: TextStyle(
              color: Styles.color.greyBlackText, fontSize: Styles.fontSize.s),
          borderRadius: Styles.borderRadius.xl,
          onTap: () => Get.toContentDetail(model.contentId),
        )
      ],
    );
  }

  Widget _buildVideos() {
    return SizedBox(
      height: 148.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: model.videos.length,
        itemBuilder: (ctx, i) => VideoActressBaseCell.small(model.videos[i]),
        separatorBuilder: (ctx, i) => SizedBox(width: 6.w),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: profilePadding ?? EdgeInsets.zero,
          child: _buildProfile(),
        ),
        SizedBox(height: 12.w),
        _buildVideos(),
      ],
    );
  }
}
