import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/assets/assets.dart';

import '../../assets/styles.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';

class VideoTypeBanner extends StatelessWidget {
  final VideoTypeEnum videoType;
  final double? price;
  final bool? showFree;
  const VideoTypeBanner(
      {super.key, required this.videoType, required this.price, this.showFree});
  @override
  Widget build(BuildContext context) {
    Widget? child;
    if (videoType == VideoTypeValueEnum.Pay) {
      final gold = (price ?? .0).toStringAsShort();
      child = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(Assets.iconGold, width: 13.w, height: 13.w),
          SizedBox(width: 3.w),
          Text(
            gold,
            style: TextStyle(
              fontSize: Styles.fontSize.xs,
              color: Styles.color.whiteText,
            ),
          )
        ],
      );
    } else if (videoType == VideoTypeValueEnum.VIP) {
      child = Text(
        'VIP',
        style: TextStyle(
          fontSize: 11.w,
          color: const Color(0xff2E0000),
          fontWeight: FontWeight.w500
        ),
      );
    } else if (showFree == true && videoType == VideoTypeValueEnum.Commmon) {
      child = Text(
        '免费',
        style: TextStyle(
          fontSize: Styles.fontSize.xs,
          color: Styles.color.whiteText,
        ),
      );
    }
    else {
      return const SizedBox.shrink();
    }

    return Container(
      width: 38.w,
      height: 18.w,
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.mDiagonalRight,
        gradient: videoType == VideoTypeValueEnum.VIP
            ? const LinearGradient(
            colors: [
              Color(0xffFFE0C9),
              Color(0xffFFD5A7),
        ])
            : null,
        color: videoType == VideoTypeValueEnum.VIP
            ? null
            : videoType == VideoTypeValueEnum.Pay
                ? Styles.color.primaryLight
                : Color(0xff1263FF),
      ),
      child: Center(child: child),
    );
  }
}
