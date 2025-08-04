import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/community/info_promotion_content_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/comics/comics_details.dart';

class InfoPromotionContentCell extends StatelessWidget {
  final InfoPromotionContentModel data;

  const InfoPromotionContentCell({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: data.type == 0
          ? TextView(text: data.text ?? '').paddingBottom(12.w)
          : data.type == 1
              ? ClipRRect(
                  borderRadius: Styles.borderRaidus.xs,
                  child: ImageView(
                    src: data.image ?? '',
                    fit: BoxFit.contain,
                  ),
                ).paddingBottom(12.w)
              : Text.rich(
                  TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                          text: data.infoVideo?.head ?? '',
                          style: TextStyle(
                              color: COLOR.hexColor('#FF0000'),
                              fontSize: 14.w)),
                      TextSpan(
                          text: data.infoVideo?.title ?? '',
                          style: TextStyle(
                              color: COLOR.hexColor('#004AFF'),
                              fontSize: 14.w)),
                    ],
                  ),
                ).paddingBottom(12.w).onOpaqueTap(() {
                  data.infoVideo?.type == 1
                      ? Get.toPlayVideo(videoId: data.infoVideo?.targetId ?? 0)
                      : data.infoVideo?.type == 2
                          ? Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ComicsDetails(
                                        comicsId: data.infoVideo?.targetId ?? 0,
                                      )))
                          : kAdjump(
                              data.infoVideo?.jumpUrl, data.infoId ?? 0, 3);
                }),
    ).baseMarginHorizontal;
  }
}
