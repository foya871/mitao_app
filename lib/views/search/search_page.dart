/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 14:04:12
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-08 14:52:45
 * @FilePath: /mitao_app/lib/src/modules/search/search_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/search/coms/hot_comics.dart';
import 'package:mitao_app/views/search/coms/hot_video.dart';
import 'package:mitao_app/views/search/search_controller.dart';
import 'package:mitao_app/views/search/search_history.dart';
import 'package:mitao_app/views/search/search_hotword.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State createState() => _SearchPage();
}

class _SearchPage extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchTextController = TextEditingController();
  final searchvc = Get.find<SearchPageController>();
  var searchType = int.parse(Get.arguments);
  void handleSearch([String? v]) {
    if (searchTextController.text.isEmpty && v == null) return;
    String word = v ?? searchTextController.text;
    searchvc.addHistory(word);
    Get.toNamed(Routes.searchresult,
        arguments: {'word': word, 'searchType': searchType.toString()});
  }

  late TabController tabController;

  final _tabs = [
    {
      'name': '本周最热',
      'type': 1,
    },
    {
      'name': '本月最热',
      'type': 2,
    },
    {
      'name': '上月最热',
      'type': 3,
    },
  ];

  @override
  void initState() {
    tabController = TabController(length: _tabs.length, vsync: this);

    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  Widget buildTabbar() {
    return TabBar(
        labelColor: COLOR.hexColor('#D8201D'),
        unselectedLabelColor: COLOR.hexColor('#666666'),
        indicatorColor: COLOR.hexColor('D8201D'),
        labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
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
        tabs: _tabs.map((v) => Tab(text: '${v['name']}')).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: COLOR.hexColor('#ffffff'),
        appBar: AppBar(
          shadowColor: const Color.fromRGBO(0, 0, 0, 0),
          surfaceTintColor: COLOR.hexColor('#ffffff'),
          automaticallyImplyLeading: false,
          title: Flex(
            direction: Axis.horizontal,
            children: [
              IconButton(
                iconSize: 22,
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: COLOR.hexColor('#999999'),
                ),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                  child: Container(
                      width: 298.w,
                      height: 38.w,
                      clipBehavior: Clip.hardEdge,
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(right: 20.w),
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.w),
                          color: COLOR.hexColor('f5f5f5')),
                      child: Flex(
                        direction: Axis.horizontal,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/search/ic_sss.png',
                            width: 18.w,
                            height: 14.w,
                          ).onOpaqueTap(() {
                            Get.toNamed(Routes.filmLibrary);
                          }),
                          Padding(padding: EdgeInsets.only(left: 11.w)),
                          Text(
                            '片库',
                            style: TextStyle(
                                color: COLOR.hexColor('#666666'),
                                fontSize: 13.w),
                          ).onOpaqueTap(() {
                            Get.toNamed(Routes.filmLibrary);
                          }),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 10.w),
                            width: 1.w,
                            height: 14.w,
                            color: COLOR.hexColor('#666666'),
                          ),
                          Expanded(
                              child: TextField(
                            style:
                                TextStyle(color: Colors.black, fontSize: 13.w),
                            controller: searchTextController,
                            onSubmitted: (value) {
                              searchvc.addHistory(value);
                              handleSearch(value);
                            },
                            decoration: InputDecoration(
                                isCollapsed: true,
                                hintText: "输入搜索内容",
                                hintStyle: TextStyle(
                                    color:
                                        const Color.fromRGBO(255, 255, 255, 0),
                                    fontSize: 13.w),
                                enabledBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Color.fromRGBO(0, 0, 0, 0))),
                                focusedBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Color.fromRGBO(0, 0, 0, 0)))),
                          ))
                        ],
                      ))),
              GestureDetector(
                onTap: handleSearch,
                child: Text(
                  '搜索',
                  style: TextStyle(
                      color: COLOR.hexColor('#333333'), fontSize: 16.w),
                ),
              )
            ],
          ),
          backgroundColor: COLOR.hexColor('#ffffff'),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 0.w),
            child: NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                // 返回一个 Sliver 数组给外部可滚动组件。
                return <Widget>[
                  const SliverToBoxAdapter(
                    child: SearchHistory(),
                  ),
                  const SliverToBoxAdapter(
                    child: SearchHotWord(),
                  ),
                  SliverAppBar(
                    pinned: true,
                    title: buildTabbar(),
                    elevation: 0,
                    leadingWidth: 0,
                    backgroundColor: COLOR.hexColor('#ffffff'),
                    shadowColor: const Color.fromRGBO(0, 0, 0, 0),
                    surfaceTintColor: COLOR.hexColor('#ffffff'),
                    leading: const SizedBox.shrink(),
                  ),
                ];
              },
              body: TabBarView(
                controller: tabController,
                children: _tabs.map((v) {
                  return Container(
                      color: COLOR.hexColor('#ffffff'),
                      child: searchType == 3
                          ? HotComics(loadType: v['type'] as int)
                          : HotVideo(
                              loadType: v['type'] as int,
                              searchType: searchType == 4 ? 1 : searchType));
                }).toList(),
              ),
            )));
  }
}
