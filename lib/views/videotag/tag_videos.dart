/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 19:35:07
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-23 11:26:46
 * @FilePath: /mitao_app/lib/src/views/videotag/tag_videos.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:mitao_app/views/videotag/short_tag_video_list.dart';
import 'package:mitao_app/views/videotag/tagvideo_list.dart';

class TagVideos extends StatefulWidget {
  final int mark;
  final String tagsTitle;
  final int videoMark;
  const TagVideos(
      {super.key,
      required this.mark,
      required this.tagsTitle,
      required this.videoMark});

  @override
  State<TagVideos> createState() => _TagVideos();
}

class _TagVideos extends State<TagVideos> with SingleTickerProviderStateMixin {
  late TabController tabController;
  final _tabs = [
    {'name': '最多观看', 'type': 1},
    {'name': '最近更新', 'type': 2},
    {'name': '最多收藏', 'type': 3},
  ];

  @override
  void initState() {
    tabController =
        TabController(length: _tabs.length, vsync: this, initialIndex: 1);
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: COLOR.hexColor('#ffffff'),
        appBar: AppBar(
          title: Text(
            widget.tagsTitle,
          ),
          backgroundColor: COLOR.hexColor('#ffffff'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: Column(
              children: [
                Container(
                  height: 1.0,
                  color: COLOR.hexColor('#F0F0F0'),
                ),
                TabBar(
                    labelColor: COLOR.hexColor('#D8201D'),
                    unselectedLabelColor: COLOR.hexColor('#666666'),
                    indicatorColor: COLOR.hexColor('D8201D'),
                    labelStyle:
                        TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
                    unselectedLabelStyle:
                        TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
                    dividerColor: Colors.transparent,
                    controller: tabController,
                    indicatorPadding: EdgeInsets.only(bottom: 6.w),
                    indicator: EasyFixedIndicator(
                      color: COLOR.hexColor('D8201D'),
                      width: 10.w,
                      height: 3.w,
                    ),
                    tabs: _tabs.map((v) => Tab(text: '${v['name']}')).toList())
              ],
            ),
          ),
        ),
        body: TabBarView(
          controller: tabController,
          children: _tabs.map((v) {
            return Container(
                color: COLOR.hexColor('#ffffff'),
                child: widget.videoMark == 2
                    ? ShortTagVideoList(
                        sortType: v['type'] as int, tagsTitle: widget.tagsTitle)
                    : TagvideoList(
                        sortType: v['type'] as int,
                        tagsTitle: widget.tagsTitle,
                        mark: widget.mark,
                        videoMark: widget.videoMark,
                      ));
          }).toList(),
        ));
  }
}
