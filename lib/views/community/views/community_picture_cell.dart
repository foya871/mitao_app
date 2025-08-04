import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/model/community/community_video_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';

class CommunityPictureCell extends StatelessWidget {
  final CommunityModel data;
  final int width;
  final int height;
  late CommunityVideoModel videoBean = CommunityVideoModel.fromJson({});
  late List<String> images = [];
  late int totalNum = 0;
  late int lastNum = 0;
  late bool hasVideo = false;

  CommunityPictureCell(
      {super.key,
      required this.data,
      required this.width,
      required this.height});

  void setPicture() {
    if (data.coverImg != null) {
      images.addAll(data.coverImg!);
      if (images.length > 1) {
        images = images.sublist(0, 1);
      }
    }

    if (data.images != null) {
      totalNum = data.images!.length;
      lastNum = totalNum - 1;
    }

    // if (data.video != null) {
    //   videoBean = data.video!;
    //   hasVideo = true;
    //   images.add(videoBean.coverImg ?? '');
    // }
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    return images.isNotEmpty
        ? images.length == 1
            ? Stack(
                children: <Widget>[
                  hasVideo == true
                      ? ImageView(
                          src: images[0] ?? '',
                          width: 372.w,
                          height: 210.w,
                          borderRadius: BorderRadius.circular((10)),
                        )
                      : ImageView(
                          src: images[0] ?? '',
                          borderRadius: BorderRadius.circular((10)),
                          fit: BoxFit.contain,
                        ),
                  hasVideo == true
                      ? Positioned(
                          top: 0,
                          left: 0,
                          bottom: 0,
                          right: 0,
                          child: Center(
                            child: Image.asset(
                              'assets/engagement/icon_video_play.png',
                              width: 45.w,
                              height: 45.w,
                            ),
                          ))
                      : const SizedBox.shrink(),
                  lastNum > 0
                      ? Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            width: 35.w,
                            height: 20.w,
                            decoration: BoxDecoration(
                              color: COLOR.hexColor('#4D000000'),
                              borderRadius: BorderRadius.circular((10)),
                            ),
                            child: Center(
                              child: TextView(
                                text: '+$lastNum',
                                color: Colors.white,
                                fontSize: 12.w,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ],
              ).paddingBottom(10.w)
            : Wrap(
                    spacing: 10.w,
                    runSpacing: 10.w,
                    children: images.asMap().entries.map((e) {
                      return e.key == images.length - 1
                          ? Stack(
                              children: <Widget>[
                                ImageView(
                                  src: e.value,
                                  width: width.w,
                                  height: height.w,
                                  borderRadius: BorderRadius.circular((10)),
                                ),
                                hasVideo == true
                                    ? Positioned(
                                        top: 0,
                                        left: 0,
                                        bottom: 0,
                                        right: 0,
                                        child: Center(
                                          child: Image.asset(
                                            'assets/engagement/icon_video_play.png',
                                            width: 40.w,
                                            height: 40.w,
                                          ),
                                        ))
                                    : const SizedBox.shrink(),
                                lastNum > 0
                                    ? Positioned(
                                        bottom: 5,
                                        right: 5,
                                        child: Container(
                                          width: 35.w,
                                          height: 20.w,
                                          decoration: BoxDecoration(
                                            color: COLOR.hexColor('#4D000000'),
                                            borderRadius:
                                                BorderRadius.circular((10)),
                                          ),
                                          child: Center(
                                            child: TextView(
                                              text: '+$lastNum',
                                              color: Colors.white,
                                              fontSize: 12.w,
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ],
                            )
                          : ImageView(
                              src: e.value,
                              width: width.w,
                              height: height.w,
                              borderRadius: BorderRadius.circular((10)),
                            );
                    }).toList())
                .paddingBottom(10.w)
        : const SizedBox.shrink();
  }
}
