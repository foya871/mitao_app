/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 10:02:47
 * @LastEditTime: 2024-12-06 19:56:19
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/player/views/player_related_videos.dart
 */

import 'package:mitao_app/components/grid_view/heighted_grid_view.dart';
import 'package:mitao_app/components/play_list_cell/play_list_cell.dart';
import 'package:mitao_app/utils/color.dart';

import 'package:mitao_app/views/player/play_classify_list.dart';
import 'package:mitao_app/views/player/views/av_long_cell.dart';
import 'package:mitao_app/views/player/views/player_common_info.dart';
import 'package:mitao_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/utils/extension.dart';

class PlayerRelatedVideosWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerRelatedVideosWidget({super.key, required this.vc});

  _buildTitle(String txt) {
    return SliverToBoxAdapter(
      child: Text(
        txt,
        style: TextStyle(
            color: COLOR.hexColor("#333"),
            fontSize: 16.w,
            fontWeight: FontWeight.w600),
      ).marginHorizontal(14.w).marginTop(10.w),
    );
  }

  Widget _buildPlayListTitle(context) {
    return vc.playLists.isEmpty
        ? const SizedBox.shrink()
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '相关播单',
                style: TextStyle(
                    color: COLOR.hexColor("#333"),
                    fontSize: 16.w,
                    fontWeight: FontWeight.w600),
              ),
              Container(
                alignment: Alignment.centerRight,
                width: 30.w,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: COLOR.hexColor('#999999'),
                  size: 20.w,
                ),
              ).onOpaqueTap(() {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PlayClassifyList()));
              })
            ],
          ).marginHorizontal(14.w).marginTop(14.w);
  }

  Widget _buildListView() {
    return SliverToBoxAdapter(
      child: vc.playLists.isEmpty
          ? const SizedBox.shrink()
          : Container(
              margin: EdgeInsets.only(top: 15.w, left: 14.w, bottom: 10.w),
              height: 140.w,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: vc.playLists.length,
                  itemBuilder: (_, idx) {
                    return PlayListCell(
                      model: vc.playLists[idx],
                      haveBg: true,
                    ).marginRight(12.w);
                  })),
    );
  }

  _buildGuessLikes() {
    return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
        sliver: HeightedGridView.sliver(
            crossAxisCount: 1,
            itemCount: vc.guessLikeItems.length,
            itemBuilder: (_, index) {
              final item = vc.guessLikeItems[index];
              return AvLongCell(
                item: item,
              ).onTap(() {
                vc.fetchVideoDetailByVideoId(item.videoId!);
              });
            },
            rowSepratorBuilder: (context, index) => SizedBox(height: 10.w)));
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        PlayerCommonInfoWidget(vc: vc),
        _buildPlayListTitle(context).sliver,
        _buildListView(),
        _buildTitle("猜你喜欢"),
        _buildGuessLikes(),
      ],
    );
  }
}
