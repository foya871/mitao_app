/*
 * @Author: wdz
 * @Date: 2025-06-13 13:47:20
 * @LastEditTime: 2025-06-19 21:20:23
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /mitao_app/lib/components/announcement/vertical_group_ads.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/utils/extension.dart';
import '../../model/activity/activity_model.dart';
import '../../utils/ad_jump.dart';
import '../ImageView.dart';

class VerticalGroupAds extends StatelessWidget {
  final List<ActivityModel> models;
  final VoidCallback? dismiss;
  const VerticalGroupAds({
    super.key,
    required this.models,
    this.dismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 330.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: BoxConstraints(
                maxHeight: 460.w, minWidth: 330.w, maxWidth: 330.w),
            child: SingleChildScrollView(
              child: Wrap(
                runSpacing: 5.w,
                children: models
                    .map((e) => ImageView(
                          src: e.coverPicture ?? '',
                          width: 330.w,
                          height: 150.w,
                          borderRadius: BorderRadius.circular(5.w),
                        ).onTap(() => kAdjump(e.actUrl ?? '', e.actId ?? 0, 2)))
                    .toList(),
              ),
            ),
          ),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white).onTap(dismiss)
        ],
      ),
    );
  }
}
