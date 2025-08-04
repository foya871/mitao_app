import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/model/pay/play_list_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';

class BloggerVideoCell extends StatelessWidget {
  const BloggerVideoCell({super.key, required this.data});

  final PlayListModel data;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 114.w,
                  height: 114.w,
                  clipBehavior: Clip.hardEdge,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(8.w)),
                  child: ImageView(src: data.coverImg ?? ''),
                ),
                Positioned(
                    right: 4.w,
                    top: 4.w,
                    child: Image.asset(
                      'assets/player/play_tag.png',
                      height: 16.w,
                    )),
                Positioned(
                    bottom: 0,
                    left: 0,
                    child: Container(
                      width: 114.w,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                          image: Styles.gradient.gradientImage,
                          borderRadius: BorderRadiusDirectional.only(
                              bottomEnd: Radius.circular(8.w),
                              bottomStart: Radius.circular(8.w))),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 5.w,
                          ),
                          Image.asset(
                            'assets/player/play_num.png',
                            width: 12.w,
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          Text(
                            '${data.videoNum}',
                            style:
                                TextStyle(color: Colors.white, fontSize: 12.w),
                          )
                        ],
                      ),
                    ))
              ],
            ),
            Image.asset(
              'assets/player/play_bg.png',
              width: 12.w,
            ),
          ],
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                data.playlistName ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                ),
              ),
              Row(
                children: <Widget>[
                  Text(
                    '${data.videoNum}个影片',
                    style: TextStyle(
                      color: COLOR.color_666666,
                      fontSize: 11.w,
                    ),
                  ),
                  Text(
                    '${Utils.numFmt(data.fakeWatchNum ?? 0)}浏览',
                    style: TextStyle(
                      color: COLOR.color_666666,
                      fontSize: 11.w,
                    ),
                  ).marginOnly(left: 8.w),
                ],
              ).marginOnly(top: 8.w),
            ],
          ).marginOnly(left: 13.w),
        ),
      ],
    ).onOpaqueTap(() {
      Get.toPlaylistDetail(data.playlistId!);
    });
  }
}
