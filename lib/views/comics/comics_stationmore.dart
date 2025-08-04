/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-08 14:21:45
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-23 11:26:08
 * @FilePath: /mitao_app/lib/src/views/comics/comics_stationmore.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';

import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/comics/station_list.dart';

class ComicsStationmore extends StatefulWidget {
  final int stationId;
  final String title;
  const ComicsStationmore(
      {super.key, required this.stationId, required this.title});

  @override
  State<StatefulWidget> createState() => _ComicsStationmore();
}

class _ComicsStationmore extends State<ComicsStationmore>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final _tabs = [
    {
      'name': '最多观看',
      'type': 1,
    },
    {
      'name': '最新更新',
      'type': 2,
    },
    {
      'name': '最多收藏',
      'type': 3,
    },
  ];
  var activeTab = 0;
  @override
  void initState() {
    tabController = TabController(
        length: _tabs.length, vsync: this, initialIndex: 1)
      ..addListener(() {
        if (tabController.index.toDouble() == tabController.animation?.value) {
          activeTab = tabController.index;
        }
      });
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
      appBar: AppBar(
        title: Text(widget.title),
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: Column(
              children: [
                Container(
                  height: 1.w,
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
                    tabs: _tabs.map((v) => Tab(text: '${v['name']}')).toList()),
              ],
            )),
      ),
      body: TabBarView(
        controller: tabController,
        children: _tabs.map((v) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            color: COLOR.hexColor('#ffffff'),
            child: StationList(
              orderType: v['type'] as int,
              stationId: widget.stationId,
            ),
          );
        }).toList(),
      ),
    );
  }
}
