/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-15 11:52:10
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-30 10:36:02
 * @FilePath: /mitao_app/lib/src/views/mine/favorite/views/favorite_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';

import 'package:mitao_app/utils/color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/views/mine/buy/views/mine_short_video_list.dart';
import 'package:mitao_app/views/mine/favorite/views/favorite_community.dart';
import 'package:mitao_app/views/mine/favorite/views/favorite_game.dart';
import 'package:mitao_app/views/mine/favorite/views/favorite_novel.dart';
import 'package:mitao_app/views/mine/favorite/views/favorite_video_page.dart';

import 'like_play_list.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});

  final List tabs = ['视频', '帖子', '游戏', '抖阴', '小说', '播单'];

  Widget initList(String v) {
    switch (v) {
      case '视频':
        return const FavoriteVideoPage(
          isBuy: false,
        );
      case '帖子':
        return const FavoriteCommunity(
          isBuy: false,
        );
      case '抖阴':
        return const MineShortVideoList(isbuy: false);
      case '游戏':
        return const FavoriteGame(
          isBuy: false,
        );
      case '播单':
        return const LikePlayList();

      default:
        return const FavoriteNovel();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: TabBarView(
          children: tabs.map((v) {
            return initList(v);
          }).toList(),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text("我的收藏",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#333333"),
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          )),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Column(
          children: [
            Container(
              width: 400.w,
              height: 1.w,
              color: COLOR.hexColor('#F0F0F0'),
            ),
            TabBar(
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                labelColor: COLOR.hexColor('#D8201D'),
                unselectedLabelColor: COLOR.hexColor('#666666'),
                indicatorColor: COLOR.hexColor('D8201D'),
                labelStyle:
                    TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
                unselectedLabelStyle:
                    TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
                dividerColor: Colors.transparent,
                indicatorPadding: EdgeInsets.only(bottom: 6.w),
                indicator: EasyFixedIndicator(
                  color: COLOR.hexColor('D8201D'),
                  width: 10.w,
                  height: 3.w,
                ),
                tabs: tabs.map((v) => Tab(text: v)).toList())
          ],
        ),
      ),
    );
  }
}
