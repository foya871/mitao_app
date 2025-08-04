import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../utils/extension.dart';
import '../../../assets/styles.dart';
import '../../../components/easy_button.dart';
import '../../../components/expandable/easy_expandable_text.dart';
import '../../../model/play/video_detail_model.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../videotag/tag_videos.dart';
import 'popup/short_reason_type_dialog.dart';

///
/// 左边文字区域， 标签，名称，购买信息
///
class ShortVPDescArea extends StatefulWidget {
  final VideoDetail detail;
  final VoidCallback? onTapBuy;

  const ShortVPDescArea({super.key, required this.detail, this.onTapBuy});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<ShortVPDescArea> {
  VideoDetail get detail => widget.detail;

  Widget _buildOneTag(String tag) => Container(
        height: 20.w,
        padding: EdgeInsetsDirectional.symmetric(horizontal: 6.w),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(0, 0, 0, 0.35),
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: Text(
          tag,
          style: kTextStyle(Colors.white, fontsize: 13.w),
        ),
      ).onOpaqueTap(() {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) {
              return TagVideos(mark: 1, tagsTitle: tag, videoMark: 2);
            },
          ),
        );
      });

  Widget _buildTags() {
    final items = detail.tagTitles ?? [];
    if (items.isEmpty) return const SizedBox.shrink();
    return Wrap(
      runSpacing: 4.w,
      spacing: 5.w,
      children: items.map(_buildOneTag).toList(),
    );
  }

  Widget _buildTitle() => EasyExpandableText(
        detail.title ?? '',
        maxLines: 3,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildBuyInfo() {
    if (detail.canWatch == true || detail.reasonType == null) {
      return const SizedBox.shrink();
    }

    String text;
    LinearGradient? gradient;
    Color? backgroudColor;
    switch (detail.reasonType) {
      case VideoReasonTypeValueEnum.NeedPay:
        text = '支付${detail.price?.toStringAsShort() ?? 0}金币观看';
        backgroudColor = COLOR.color_9500F5;
        break;
      default:
        text = '开通VIP观看完整版';
        gradient = const LinearGradient(colors: [
          COLOR.color_F78248,
          COLOR.color_F52C0F,
          COLOR.color_F5019A
        ]);
        break;
    }
    return EasyButton(
      text,
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      height: 21.w,
      borderRadius: BorderRadius.circular(4.w),
      backgroundGradient: gradient,
      backgroundColor: backgroudColor,
      textStyle:
          kTextStyle(Colors.white, fontsize: 13.w, weight: FontWeight.w500),
      onTap: () =>
          ShortReasonTypeDialog(detail.reasonType!, onTapBuy: widget.onTapBuy)
              .show(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 3.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTags(),
        _buildBuyInfo(),
        _buildTitle(),
      ],
    );
  }
}
