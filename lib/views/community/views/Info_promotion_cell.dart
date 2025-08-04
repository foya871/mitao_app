import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/community/info_promotion_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/info_promotion_bottom_cell.dart';
import 'package:mitao_app/views/community/views/info_promotion_top_cell.dart';

class InfoPromotionCell extends StatelessWidget {
  final InfoPromotionModel data;
  final int dataType;

  const InfoPromotionCell(
      {super.key, required this.data, required this.dataType});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Visibility(
              maintainSize: false,
              maintainAnimation: true,
              maintainState: true,
              maintainInteractivity: false,
              visible: dataType != 2,
              child: InfoPromotionTopCell(
                data: data,
                showTime: false,
              ),
            ),
            SizedBox(height: 15.w),
            Stack(
              children: <Widget>[
                ClipRRect(
                  borderRadius: Styles.borderRaidus.xs,
                  child: ImageView(
                    src: data.coverImg ?? '',
                    width: MediaQuery.of(context).size.width,
                    height: 184.w,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: Visibility(
                      maintainSize: false,
                      maintainAnimation: true,
                      maintainState: true,
                      maintainInteractivity: false,
                      visible: data.iconFlag == 1,
                      child: Image.asset(
                        'assets/community/icon_info_promotion_new.png',
                        width: 59.w,
                        height: 52.w,
                      )),
                ),
              ],
            ),
            SizedBox(height: 10.w),
            TextView(
              text: data.title ?? '',
              color: COLOR.hexColor('#333333'),
              fontSize: 16.w,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 15.w),
            InfoPromotionBottomCell(
              data: data,
            ),
          ],
        ).baseMarginHorizontal,
        SizedBox(height: 20.w),
        Divider(color: COLOR.hexColor('#F0F0F0'), height: 2.w),
        SizedBox(height: 20.w),
      ],
    ).onOpaqueTap(() {
      Get.toInfoPromotionDetail(infoId: data.infoId ?? 0);
    });
  }
}
