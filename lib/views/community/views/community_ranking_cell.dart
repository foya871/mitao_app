import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/community_bottom_cell.dart';
import 'package:mitao_app/views/community/views/community_picture_cell.dart';
import 'package:mitao_app/views/community/views/community_tag_cell.dart';
import 'package:mitao_app/views/community/views/community_top_cell.dart';

class CommunityRankingCell extends StatelessWidget {
  final CommunityModel data;
  final int index;

  const CommunityRankingCell({
    super.key,
    required this.data,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Container(
              width: 124.w,
              height: 36.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/community/icon_community_banking_top.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 59.w, top: 10.w),
                child: Text(
                  '第${index + 1}名',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ).marginOnly(left: 8.w),
            TextView(
              text: '近一日收到${data.interactive}互动',
              color: COLOR.color_333333,
              fontSize: 14.w,
              fontWeight: FontWeight.w400,
            )
          ],
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: COLOR.hexColor('#FF6969'),
              width: 1.w,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Padding(
            padding: EdgeInsets.only(
                left: 14.w, top: 20.w, right: 14.w, bottom: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CommunityTopCell(
                  data: data,
                  showTime: false,
                ),
                SizedBox(height: 15.w),
                TextView(
                  text: data.title ?? '',
                  color: COLOR.hexColor('#333333'),
                  fontSize: 14.w,
                ).paddingBottom(10.w),
                CommunityPictureCell(
                  data: data,
                  width: 166,
                  height: 166,
                ),
                CommunityTagCell(
                  data: data,
                ),
                CommunityBottomCell(
                  data: data,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 35.w),
      ],
    ).baseMarginHorizontal;
  }
}
