import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data_scroll_view.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/novel/novel_hot_tag_model.dart';
import 'package:mitao_app/model/novel/novel_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/novel/common/view/novel_grid_view.dart';
import 'package:mitao_app/views/novel/controllers/novel_search_page_controller.dart';

class NovelSearchPage extends StatefulWidget {
  const NovelSearchPage({super.key});

  @override
  State<StatefulWidget> createState() => _NovelSearchPageState();
}

class _NovelSearchPageState extends State<NovelSearchPage> {
  final controller = Get.find<NovelSearchPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildSearchBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('热门标签'),
                    SizedBox(height: 10.h),
                    _buildTagViews(),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 15.h), // Spacer
            ),
            SliverAppBar(
              pinned: true,
              title: TabBar(
                controller: controller.tabController,
                isScrollable: false,
                labelColor: COLOR.color_DD001B,
                indicatorColor: COLOR.color_DD001B,
                tabs: controller.tabs,
                dividerHeight: 0,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
                indicator: EasyFixedIndicator(
                  color: COLOR.color_DD001B,
                  width: 10.w,
                  height: 3.w,
                ),
              ),
              elevation: 0,
              leadingWidth: 0,
              backgroundColor: Colors.white,
              shadowColor: const Color.fromRGBO(0, 0, 0, 0),
              surfaceTintColor: Colors.white,
              leading: const SizedBox.shrink(),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 12.h), // Spacer
            ),
          ];
        },
        body: TabBarView(
          controller: controller.tabController,
          children: [
            Obx(
              () => _buildTabContent(controller.weeklyRanking),
            ),
            Obx(
              () => _buildTabContent(controller.monthlyRanking),
            ),
            Obx(
              () => _buildTabContent(controller.lastWeeklyRanking),
            ),
          ],
        ),
      ),
    );
  }

  _buildSearchBar() {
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
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 13.w,
                      ),
                      controller: controller.searchTextController,
                      onSubmitted: (value) {},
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
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (controller.searchTextController.text.isEmpty) {
                return;
              }
              Get.toNamed(
                Routes.novel_search_result,
                arguments: {
                  "searchType": "Keywords",
                  "searchArguments": controller.searchTextController.text,
                },
              );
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
      backgroundColor: COLOR.hexColor('#ffffff'),
    );
  }

  Widget _buildSectionTitle(String title) {
    return TextView(
      text: title,
      fontSize: 16.w,
      color: COLOR.color_333333,
      textAlign: TextAlign.start,
    );
  }

  Widget _buildTagViews() {
    return SizedBox(
      width: double.infinity,
      child: Obx(
        () => Wrap(
          spacing: 6.w,
          runSpacing: 13.h,
          children: controller.hotTags.value.map((hotTag) {
            return _buildTagItem(hotTag);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildTagItem(NovelHotTagModel model) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          Routes.novel_search_result,
          arguments: {
            "searchType": "hotTag",
            "searchArguments": model.hotWordName,
            "searchHotTagId": model.tagId,
          },
        );
      },
      child: Container(
        height: 29.h,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        decoration: BoxDecoration(
          color: COLOR.randomColor(),
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextView(
              text: model.hotWordName ?? "",
              fontSize: 12.w,
              color: Colors.white,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(List<NovelModel> novels) {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: true,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: novels.isNotEmpty
            ? NovelGridView(novels)
            : const NoDataScrollView(),
      ),
    );
  }
}
