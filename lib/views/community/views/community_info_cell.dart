/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-30 15:02:20
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-12-04 15:54:57
 * @FilePath: /mitao_app/lib/src/views/community/views/community_info_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/env/environment_service.dart';
import 'package:mitao_app/model/community/community_info_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';

class CommunityInfoCell extends StatelessWidget {
  final CommunityInfoModel data;

  const CommunityInfoCell({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: data.dataType == 0
          ? Padding(
              padding: EdgeInsets.only(bottom: 12.w),
              child: TextView(text: data.text ?? ''),
            )
          : data.dataType == 1
              ? ClipRRect(
                  borderRadius: BorderRadius.circular((10)),
                  child: ImageView(
                    src: data.image ?? '',
                    fit: BoxFit.contain,
                    clipWidth: 480,
                  ),
                ).paddingBottom(12.w)
              : Stack(
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: Styles.borderRaidus.xs,
                      child: ImageView(
                        src: data.video?.coverImg ?? '',
                        width: MediaQuery.of(context).size.width,
                        height: 186.w,
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      right: 0,
                      bottom: 0,
                      child: Center(
                        child: Image.asset(
                          'assets/engagement/icon_video_play.png',
                          width: 39.w,
                          height: 39.w,
                        ),
                      ),
                    ),
                  ],
                ).onOpaqueTap(() {
                  if (data.video == null) return;
                  final ww = data.video!.width ?? 16.0;
                  final w = ww == 0 ? 16.0 : ww;

                  final hh = data.video!.height ?? 9.0;
                  final h = hh == 0 ? 9.0 : hh;
                  final asp = w / h;
                  final playPath = Environment.buildAuthPlayUrlString(
                      videoUrl: data.video?.videoUrl,
                      authKey: data.video?.authKey,
                      id: data.video?.cdnRes?.id);
                  Get.toComonVideoPlay(url: playPath, asp: asp);
                }),
    ).baseMarginHorizontal;
  }
}
