import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:mitao_app/views/community/views/community_bottom_cell.dart';
import 'package:mitao_app/views/community/views/community_content_cell.dart';
import 'package:mitao_app/views/community/views/community_picture_cell.dart';
import 'package:mitao_app/views/community/views/community_tag_cell.dart';
import 'package:mitao_app/views/community/views/community_top_cell.dart';

class CommunityCell extends StatelessWidget {
  final CommunityModel data;
  final bool hideTopView;
  final bool isAttentionType;

  const CommunityCell({
    super.key,
    required this.data,
    required this.hideTopView,
    this.isAttentionType = false,
  });

  Widget _buildTimeAndWatchTimes() {
    final time = Utils.dateAgo(data.checkAt ?? "");
    final times = Utils.numFmt(data.fakeWatchTimes ?? 0);
    return TextView(
      text: "$time·$times观看",
      color: COLOR.color_999999,
      fontSize: 12.w,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Visibility(
          maintainSize: false,
          maintainAnimation: true,
          maintainState: true,
          maintainInteractivity: false,
          visible: !hideTopView,
          child: CommunityTopCell(
            data: data,
            showTime: false,
          ).basePaddingHorizontal.paddingTop(20.w),
        ),
        SizedBox(height: 15.w),
        CommunityContentCell(
          data: data,
          showTopics: isAttentionType,
        ).basePaddingHorizontal.paddingBottom(10.w),
        if (isAttentionType)
          _buildTimeAndWatchTimes().paddingBottom(8.w).basePaddingHorizontal,
        CommunityPictureCell(
          data: data,
          width: 181,
          height: 181,
        ).basePaddingHorizontal,
        if (!isAttentionType)
          CommunityTagCell(
            data: data,
          ).basePaddingHorizontal,
        CommunityBottomCell(
          data: data,
          showShareButton: isAttentionType,
          showPreviewNum: !isAttentionType,
        ).baseMarginHorizontal,
        SizedBox(height: 20.w),
        Divider(height: 2.w, color: COLOR.hexColor('#F0F0F0')),
      ],
    ).onOpaqueTap(() {
      Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
    });
  }
}
