/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 09:55:00
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-08 14:52:54
 * @FilePath: /mitao_app/lib/src/modules/search/search_result_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/search/result/search_comics_result.dart';
import 'package:mitao_app/views/search/result/search_dynamic_result.dart';
import 'package:mitao_app/views/search/result/search_short_result.dart';
import 'package:mitao_app/views/search/result/search_video_result.dart';
import 'package:mitao_app/views/search/search_controller.dart';

import '../../../routes/routes.dart';
import 'search_novel_result.dart';
import 'search_topics_result.dart';
import 'search_user_result.dart';

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key});

  @override
  State createState() => _SearchResultPage();
}

class _SearchResultPage extends State<SearchResultPage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchTextController = TextEditingController();

  final searchvc = Get.find<SearchPageController>();

  late TabController tabController;
  final _tabs = [
    {
      'name': '视频',
      'type': 1,
    },
    {
      'name': '动漫',
      'type': 2,
    },
    {
      'name': '漫画',
      'type': 3,
    },
    {
      'name': '帖子',
      'type': 4,
    },
    {
      'name': '抖阴',
      'type': 7,
    },
    {
      'name': '用户',
      'type': 8,
    },
    {
      'name': '圈子',
      'type': 9,
    },
    {
      'name': '成人小说',
      'type': 5,
    },
  ];
  var activeTab = 0;

  void handleSearch([String? v]) {
    if (searchTextController.text.isEmpty && v == null) return;
    String words = v ?? searchTextController.text;

    searchvc.addHistory(words);
  }

  @override
  void initState() {
    searchTextController.text = Get.arguments['word'];
    var searchType = int.parse(Get.arguments['searchType'] ?? '0');
    tabController = TabController(
        length: _tabs.length,
        vsync: this,
        initialIndex: searchType > 4 ? 0 : searchType - 1)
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

  initListWidget(type) {
    switch (type) {
      case 1:
      case 2:
        return SearchVideoResult(searchType: type);
      case 3:
        return SearchComicsResult(searchType: type);
      case 4:
        return SearchDynamicResult(
          searchType: type,
        );
      case 5:
        return SearchNovelResult(
          searchType: type,
        );
      case 6:
        return SearchShortResult(
          searchType: type,
        );
      case 8:
        return SearchUserResult(
          searchType: type,
        );
      case 9:
        return SearchTopicsResult(
          searchType: type,
        );
      default:
        return SearchShortResult(
          searchType: type,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            backgroundColor: COLOR.hexColor('#ffffff'),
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
                              style: TextStyle(
                                  color: Colors.black, fontSize: 13.w),
                              controller: searchTextController,
                              onSubmitted: (value) {
                                searchvc.addHistory(value);
                                handleSearch(value);
                              },
                              decoration: InputDecoration(
                                  isCollapsed: true,
                                  hintText: "输入搜索内容",
                                  hintStyle: TextStyle(
                                      color: const Color.fromRGBO(
                                          255, 255, 255, 0),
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
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TabBar(
                      tabAlignment: TabAlignment.start,
                      isScrollable: true,
                      labelColor: COLOR.hexColor('#D8201D'),
                      unselectedLabelColor: COLOR.hexColor('#666666'),
                      indicatorColor: COLOR.hexColor('dd001b'),
                      labelStyle: TextStyle(
                          fontSize: 12.w, fontWeight: FontWeight.w500),
                      unselectedLabelStyle: TextStyle(
                          fontSize: 12.w, fontWeight: FontWeight.w400),
                      dividerColor: Colors.transparent,
                      controller: tabController,
                      indicatorPadding: EdgeInsets.only(bottom: 6.w),
                      indicator: EasyFixedIndicator(
                        color: COLOR.hexColor('D8201D'),
                        width: 10.w,
                        height: 3.w,
                      ),
                      labelPadding: EdgeInsets.only(right: 14.w),
                      tabs:
                          _tabs.map((v) => Tab(text: '${v['name']}')).toList()),
                  Container(
                    width: 42.w,
                    height: 16.w,
                    child: Image.asset(
                      Assets.iconFilter,
                      width: 42.w,
                      height: 16.w,
                    ),
                  ).onOpaqueTap(() {
                    Get.toNamed(Routes.filmLibrary);
                  }),
                ],
              ).paddingOnly(left: 14.w, right: 14.w),
            ),
          ),
          body: TabBarView(
            controller: tabController,
            children: _tabs.map((v) {
              return Container(
                  color: COLOR.hexColor('#ffffff'),
                  child: initListWidget(v['type']));
            }).toList(),
          ),
        ));
  }
}
