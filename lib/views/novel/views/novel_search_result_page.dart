import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data_scroll_view.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/novel/common/view/novel_grid_view.dart';
import 'package:mitao_app/views/novel/controllers/novel_search_page_result_controller.dart';

class NovelSearchResultPage extends StatefulWidget {
  const NovelSearchResultPage({super.key});

  @override
  State<StatefulWidget> createState() => _NovelSearchResultPageState();
}

class _NovelSearchResultPageState extends State<NovelSearchResultPage> {
  final controller = Get.find<NovelSearchResultPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: controller.pageType == "Keywords" ? _searchBar() : _defaultBar(),
      body: _buildBody(),
    );
  }

  _defaultBar() {
    return AppBarView(
      titleText: controller.searchArgument.value,
      isShowBottomLine: true,
    );
  }

  AppBar _searchBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      surfaceTintColor: Colors.white,
      automaticallyImplyLeading: true,
      titleSpacing: 0,
      title: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(
              child: Container(
                  width: double.infinity,
                  height: 38.w,
                  clipBehavior: Clip.hardEdge,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(right: 20.w),
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.w),
                    color: COLOR.color_F5F5F5,
                  ),
                  child: Flex(
                    direction: Axis.horizontal,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller.searchTextController,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 13.w,
                          ),
                          decoration: InputDecoration(
                            isCollapsed: true,
                            hintText: "搜索喜欢看的小说",
                            hintStyle: TextStyle(
                                color: COLOR.color_999999, fontSize: 13.w),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Image.asset(
                        Assets.iconSearch,
                        height: 18.w,
                        width: 18.w,
                      ),
                    ],
                  ))),
          GestureDetector(
            onTap: () {
              controller.searchArgument.value =
                  controller.searchTextController.text;
              controller.loadNovelList(isRefresh: true);
            },
            child: Container(
              margin: EdgeInsets.only(right: 14.w),
              child: TextView(
                text: '搜索',
                color: COLOR.color_333333,
                fontSize: 16.w,
              ),
            ),
          )
        ],
      ),
      backgroundColor: Colors.white,
    );
  }

  Widget _buildBody() {
    return BaseRefreshWidget(
      controller,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () => controller.novelLists.length > 0
              ? NovelGridView(controller.novelLists.value)
              : NoDataScrollView(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.searchTextController.dispose();
    super.dispose();
  }
}
