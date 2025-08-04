import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../model/content_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/extension.dart';
import '../../ImageView.dart';

class ContentActressCell extends StatelessWidget {
  final ContentHotModel model;

  const ContentActressCell({super.key, required this.model});

  Widget _buildPortrait() {
    return ImageView(
      src: model.headImg,
      width: 60.w,
      height: 60.w,
      borderRadius: Styles.borderRadius.m,
    );
  }

  Widget _buildName() {
    return Text(
      model.contentName,
      style: TextStyle(
        fontSize: Styles.fontSize.sm,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInfo() {
    return Text(
      model.info,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Styles.color.greyWhiteText,
        fontSize: Styles.fontSize.s,
      ),
    );
  }

  Widget _buildDynamicInfo() {
    final style = TextStyle(
      color: Styles.color.greyWhiteText,
      fontSize: Styles.fontSize.s,
    );
    return Row(children: [
      Text('作品：${model.videoNum}', style: style),
      SizedBox(width: 10.w),
      Text('|', style: style),
      SizedBox(width: 10.w),
      Text('粉丝：${model.fakeBuNum}', style: style),
    ]);
  }

  Widget _buildBody() {
    return Row(
      children: [
        _buildPortrait(),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildName(),
              _buildInfo(),
              _buildDynamicInfo(),
            ],
          ),
        )
      ],
    ).onTap(() => Get.toContentDetail(model.contentId));
  }

  @override
  Widget build(BuildContext context) => _buildBody();
}
