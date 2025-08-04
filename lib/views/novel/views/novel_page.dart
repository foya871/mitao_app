import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data_scroll_view.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/novel/novel_classify_model.dart';
import 'package:mitao_app/model/novel/novel_tag_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/novel/common/view/novel_grid_view.dart';

import '../controllers/novel_page_controller.dart';

class NovelPage extends StatefulWidget {
  const NovelPage({super.key});

  @override
  State<StatefulWidget> createState() => _NovelPageState();
}

class _NovelPageState extends State<NovelPage> {
  final controller = Get.find<NovelPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: '成人小说',
        elevation: 0,
        actions: [
          GestureDetector(
            onTap: () {
              Get.toNamed(Routes.novel_search);
            },
            child: Container(
              margin: EdgeInsets.only(right: 15.w),
              child: Image.asset(
                'assets/novel/ic_search_novel.png',
                width: 18.w,
                height: 18.w,
              ),
            ),
          ),
        ],
        isShowBottomLine: false,
      ),
      body: bodyViews(),
    );
  }

  Widget bodyViews() {
    return Column(
      children: [
        filterViews(),
        Expanded(child: showContentsView()),
      ],
    );
  }

  Widget filterViews() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => _buildFilterSection(
                "综合排序",
                controller.sortings,
                (index) {
                  if (controller.selectedSorting.value == index) {
                    controller.selectedSorting.value = -1;
                    controller.currentSortingId = null;
                  } else {
                    controller.selectedSorting.value = index;
                    controller.currentSortingId = index + 1;
                  }
                },
                controller.selectedSorting,
              )),
          SizedBox(height: 15.h),
          Obx(() => _buildFilterSection(
                "全部类型",
                controller.classifys,
                (index) {
                  if (controller.selectedClassify.value == index) {
                    controller.selectedClassify.value = -1;
                    controller.currentClassifyId = null;
                  } else {
                    controller.selectedClassify.value = index;
                    var classify = controller.classifys[index];
                    controller.currentClassifyId = classify.classId ?? 0;
                  }
                },
                controller.selectedClassify,
              )),

          ///UI说暂时不要，先不删
          // SizedBox(height: 15.h),
          // Obx(() => _buildFilterSection(
          //       "全部篇幅",
          //       controller.spaces,
          //       (index) {
          //         if (controller.selectedSpace.value == index) {
          //           controller.selectedSpace.value = -1;
          //           controller.currentSpaceId = null;
          //         } else {
          //           controller.selectedSpace.value = index;
          //           controller.currentSpaceId = index + 1;
          //         }
          //       },
          //       controller.selectedSpace,
          //     )),
          // SizedBox(height: 15.h),
          // Obx(() => _buildFilterSection(
          //       "全部标签",
          //       controller.tags,
          //       (index) {
          //         var tag = controller.tags[index];
          //         if (controller.selectedTag.contains(index)) {
          //           controller.selectedTag.remove(index);
          //           controller.currentTagsId?.remove(tag.tagId);
          //         } else {
          //           controller.selectedTag.add(index);
          //           controller.currentTagsId?.add(tag.tagId ?? 0);
          //         }
          //       },
          //       controller.selectedTag,
          //       isMultiSelect: true, // Pass a flag for multi-selection
          //     )),
        ],
      ),
    );
  }

  Widget _buildFilterSection(String title, List<dynamic> options,
      Function(int) onChanged, dynamic selectedIndex,
      {bool isMultiSelect = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 23.h,
          margin: EdgeInsets.only(right: 20.w),
          decoration: BoxDecoration(
            color: COLOR.color_D8201D,
            borderRadius: BorderRadius.circular(11.5.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
          alignment: Alignment.center,
          child: TextView(
            text: title,
            textAlign: TextAlign.center,
            fontSize: 12.w,
            color: Colors.white,
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: options.asMap().entries.map((entry) {
                final index = entry.key;
                final option = entry.value;
                final isSelected = isMultiSelect
                    ? selectedIndex.contains(index)
                    : selectedIndex.value == index;
                return GestureDetector(
                  onTap: () {
                    onChanged(index);
                    controller.loadNovelList(isRefresh: true);
                  },
                  child: Container(
                    height: 23.h,
                    margin: EdgeInsets.only(right: 10.w),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? COLOR.color_D8201D : Colors.transparent,
                      borderRadius: BorderRadius.circular(11.5.r),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                    alignment: Alignment.center,
                    child: TextView(
                      text: option is NovelClassifyModel ||
                              option is NovelTagModel
                          ? option.title
                          : option,
                      textAlign: TextAlign.center,
                      fontSize: 12.w,
                      color: isSelected ? Colors.white : COLOR.color_666666,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget showContentsView() {
    return BaseRefreshWidget(
      controller,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () => controller.novelLists.isNotEmpty
              ? NovelGridView(controller.novelLists.value)
              : const NoDataScrollView(),
        ),
      ),
    );
  }
}
