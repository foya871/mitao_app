import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/circle_image.dart';
import 'package:mitao_app/components/easy_button.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/player/controllers/video_play_controller.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/views/player/views/video_progress_download_button.dart';
import 'package:mitao_app/views/videotag/tag_videos.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/utils.dart';
import 'related_video_cell.dart';

class PlayerCommonInfoWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerCommonInfoWidget({super.key, required this.vc});

  _buildVideoTitle() {
    return Text(
      vc.currentVideo.title ?? '',
      maxLines: 2,
      textAlign: TextAlign.left,
      style: TextStyle(
        color: COLOR.hexColor("#333"),
        fontSize: 16.w,
        fontWeight: FontWeight.w500,
        overflow: TextOverflow.ellipsis,
      ),
    ).paddingOnly(top: 10.w);
  }

  _buildTags() {
    final tags = vc.currentVideo.tagTitles ?? [];
    final mark = vc.currentVideo.mark ?? 1;
    return tags.isEmpty
        ? const SizedBox.shrink()
        : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: tags
                .map(
                  (e) => Container(
                    decoration: BoxDecoration(
                        color: COLOR.hexColor("#FFDAD9"),
                        borderRadius: BorderRadius.circular(4.w)),
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.w),
                    child: Text(e,
                        style: kTextStyle(COLOR.hexColor("#FF4340"),
                            fontsize: 12)),
                  ).marginOnly(right: 10.w).onTap(() {
                    Navigator.push(
                      Get.context!,
                      MaterialPageRoute(
                        builder: (BuildContext context) {
                          return TagVideos(
                              mark: mark, tagsTitle: e, videoMark: 1);
                        },
                      ),
                    );
                  }),
                )
                .toList(),
          ).marginOnly(top: 10.w);
  }

  _buildLogo() {
    return vc.currentVideo.videoId == null
        ? const SizedBox.shrink()
        : SizedBox(
            height: 40.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleImage.network(
                  vc.currentVideo.logo!,
                  size: 40.w,
                  onTap: () {
                    ///优先跳转内容号或者女优详情
                    final contentId = vc.currentVideo.contentId;
                    if (contentId != null && contentId != 0) {
                      Get.toContentDetail(contentId);
                      return;
                    }
                    Get.toBloggerDetail(userId: vc.currentVideo.userId!);
                  },
                ),
                Expanded(
                    child: SizedBox(
                  height: 40.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(vc.currentVideo.nickName!,
                          style: kTextStyle(COLOR.hexColor("#333"),
                              fontsize: 14.w, weight: FontWeight.w600)),
                      Text(
                          "${Utils.numFmtCh(vc.currentVideo.fakeWatchNum!)}次播放  ${Utils.dateFmt(vc.currentVideo.createdAt!)}发布",
                          style: kTextStyle(COLOR.hexColor("#666"),
                              fontsize: 10.w)),
                    ],
                  ),
                ).paddingOnly(left: 12.w)),
                SizedBox(
                  width: 60.w,
                  height: 23.w,
                  child: EasyButton.child(
                    Image.asset(vc.currentVideo.attention! == true
                        ? AppImagePath.player_focus_y
                        : 'assets/player/focus.png'),
                    onTap: () {
                      vc.focusVideoAuthor();
                    },
                  ),
                )
              ],
            ),
          ).marginOnly(top: 15.w);
  }

  _buildOneBtn(
    String title,
    String assname, {
    VoidCallback? tap,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          "assets/player/$assname.png",
          width: 20.w,
          height: 20.w,
        ),
        SizedBox(height: 3.w),
        Text(
          title,
          style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w),
        )
      ],
    ).onTap(() {
      if (tap != null) {
        tap();
      }
    });
  }

  _buildBtns() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildOneBtn(
          Utils.numFmt(vc.currentVideo.fakeLikes ?? 0),
          (vc.currentVideo.like ?? false) ? "like_y" : "like",
          tap: () {
            vc.toggleLikeVideo();
          },
        ),
        _buildOneBtn(
          (vc.currentVideo.favorite ?? false) ? "已收藏" : "收藏",
          (vc.currentVideo.favorite ?? false) ? "collect_y" : "collect",
          tap: () {
            vc.toggleFavVideo();
          },
        ),
        VideoProgressDownloadButton(
          detail: vc.currentVideo,
          vc: vc,
        ),
        _buildOneBtn("分享领VIP", "share", tap: () {
          Get.toNamed(Routes.share);
        })
      ],
    ).marginOnly(top: 15.w, left: 30.w, right: 30.w);
  }

  _buildAds() {
    if (vc.ads.isEmpty) {
      return const SizedBox.shrink();
    }
    return SizedBox(
      height: 85.w,
      width: 372.w,
      child: GridView.builder(
        itemCount: vc.ads.length,
        scrollDirection: Axis.horizontal,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 0,
            childAspectRatio: 8.5 / 6.0),
        itemBuilder: (context, index) {
          final item = vc.ads[index];
          return SizedBox(
              width: 60.w,
              height: 85.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 60.w,
                    width: 60.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.w)),
                    clipBehavior: Clip.hardEdge,
                    child: ImageView(
                      src: item.adImage ?? '',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text(
                    item.adName ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: kTextStyle(COLOR.color_333333, fontsize: 12.w),
                  )
                ],
              )).onOpaqueTap(() {
            kAdjump(item, item.adId ?? 0);
          });
        },
      ).marginOnly(top: 5.w),
    );
  }

  _buildLine() {
    return Container(
      height: 1.w,
      color: COLOR.hexColor("#E5E5E5"),
    ).paddingOnly(top: 10.w);
  }

  ///关联视频 原片或者解说版
  _buildOringal() {
    if (vc.currentVideo.rsVideoId == null || vc.currentVideo.rsVideoId! == 0) {
      return const SizedBox.shrink();
    }
    return Container(
      height: 56.w,
      width: double.infinity,
      decoration: BoxDecoration(
          color: COLOR.hexColor("#FFF1F0"),
          borderRadius: BorderRadius.circular(4.w),
          border: Border.all(color: COLOR.hexColor("#FFB5B5"), width: 0.5.w)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 69.w,
            height: 40.w,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.w)),
            child: ImageView(src: vc.currentVideo.hCover),
          ).marginLeft(8.w),
          Expanded(
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vc.currentVideo.rsVideoDescType! == 1
                        ? '点击观看原片'
                        : '点击观看解说版',
                    style:
                        kTextStyle(COLOR.hexColor("#FF4340"), fontsize: 12.w),
                  ),
                  Text(
                    vc.currentVideo.title!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: kTextStyle(COLOR.hexColor("#666"), fontsize: 10.w),
                  ).marginTop(5.w),
                ],
              ).marginLeft(10.w)),
          Icon(
            Icons.arrow_forward_ios_sharp,
            color: COLOR.hexColor("#FF4340"),
            size: 15.w,
          ).marginRight(10.w)
        ],
      ),
    ).marginOnly(top: 14.w).onTap(() {
      if (vc.currentVideo.rsVideoId == null || vc.currentVideo.rsVideoId == 0) {
        return;
      }
      vc.fetchVideoDetailByVideoId(vc.currentVideo.rsVideoId!);
    });
  }

  _buildRelatedWorkItems() {
    if (vc.representWorks.isEmpty) {
      return const SizedBox.shrink();
    }
    final isdm = vc.currentVideo.mark != null && vc.currentVideo.mark == 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              isdm ? '相关剧集' : "相关作品",
              textAlign: TextAlign.left,
              style: kTextStyle(COLOR.hexColor("#333"),
                  fontsize: 16.w, weight: FontWeight.w600),
            ),
            isdm
                ? Text("${vc.representWorks.length}部影片",
                    style: kTextStyle(COLOR.color_999999, fontsize: 11.w))
                : Icon(
                    Icons.arrow_forward_ios_outlined,
                    size: 15.w,
                    color: COLOR.hexColor("#999"),
                  )
          ],
        ).onTap(() {
          if (isdm) {
            return;
          }
          Get.toBloggerDetail(userId: vc.currentVideo.userId!);
        }),
        SizedBox(height: 10.w),
        SizedBox(
          height: 145.w,
          child: GridView.builder(
            itemCount: vc.representWorks.length,
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 8.w,
                crossAxisSpacing: 0,
                childAspectRatio: 145 / 182),
            itemBuilder: (context, index) {
              final item = vc.representWorks[index];
              return RelatecVideoCell(
                model: item,
                width: 182.w,
                height: 145.w,
              ).onTap(() {
                vc.fetchVideoDetailByVideoId(item.videoId!);
              });
            },
          ),
        ),
      ],
    ).marginOnly(top: 14.w, bottom: 15.w);
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAds(),
          _buildLine(),
          _buildVideoTitle(),
          _buildTags(),
          _buildLogo(),
          _buildBtns(),
          SizedBox(height: 5.w),
          _buildLine(),
          _buildOringal(),
          _buildRelatedWorkItems(),
        ],
      ).paddingSymmetric(horizontal: 14.w),
    );
  }
}
