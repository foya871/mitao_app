/*
 * @Author: guodaxia
 * @Date: 2025-04-21 15:20:10
 * @LastEditors: guodaxia
 * @LastEditTime: 2025-04-21 15:20:10
 * @FilePath: /mitao_app/lib/src/views/search/film_library/FilmLibraryPage.dart
 * @Description: 片库
 */

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/search/film_library/film_library_page_controller.dart';

import '../../../assets/assets.dart';
import '../../../components/back_to_top/floating_back_to_top_scaffold.dart';
import '../../../components/keep_alive_wrapper.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';

class FilmLibraryPage extends StatelessWidget {
  FilmLibraryPage({super.key}) : logic = Get.put(FilmLibraryPageController());

  FilmLibraryPageController logic;

  OverlayEntry? _overlayEntry;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: logic,
        builder: (logic) {
          return Scaffold(
            appBar: AppBar(
                elevation: 0,
                title: const Text('片库'),
                toolbarHeight: 48.w,
                backgroundColor: COLOR.hexColor('#ffffff'),
                shadowColor: const Color.fromRGBO(0, 0, 0, 0),
                surfaceTintColor: COLOR.hexColor('#ffffff'),
                bottom: _buildBottom(context)),
            body: Stack(
              children: [
                Positioned.fill(
                    top: 10.w,
                    child: KeepAliveWrapper(
                      child: FloatingBackToTopScaffold(
                        scrollController: logic.scrollController,
                        scrollThreshold: 1.sh,
                        body: RefreshIndicator(
                          onRefresh: () => Future.sync(
                            () => logic.pagingController.refresh(),
                          ),
                          child: PagedGridView(
                            scrollController: logic.scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            showNewPageProgressIndicatorAsGridChild: false,
                            showNewPageErrorIndicatorAsGridChild: false,
                            showNoMoreItemsIndicatorAsGridChild: false,
                            padding: EdgeInsets.only(
                                left: 14.w,
                                right: 14.w,
                                top: 20.w,
                                bottom: 8.w),
                            pagingController: logic.pagingController,
                            builderDelegate:
                                PagedChildBuilderDelegate<VideoBaseModel>(
                                    noMoreItemsIndicatorBuilder: (_) {
                              return const NoMore();
                            }, noItemsFoundIndicatorBuilder: (_) {
                              return const NoData();
                            }, itemBuilder: (context, value, index) {
                              if (logic.isListStyle) {
                                return VideoBaseCell.big(
                                    video: value, imageHeight: 186.w);
                              } else {
                                return VideoBaseCell.small(video: value);
                              }
                            }),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    mainAxisSpacing: 14.w,
                                    crossAxisSpacing: 8.w,
                                    crossAxisCount: logic.isListStyle ? 1 : 2,
                                    childAspectRatio: logic.isListStyle
                                        ? 372 / 211
                                        : 182 / 146),
                          ),
                        ),
                      ),
                    )),
                Positioned(
                  right: 0,
                  child: Container(
                    width: 24.w,
                    height: 58.w,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    decoration: BoxDecoration(
                        color: COLOR.color_D8201D,
                        borderRadius: BorderRadius.horizontal(
                            left: Radius.circular(8.r))),
                    child: Text(
                      logic.isListStyle ? "双列" : "单列",
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ).onOpaqueTap(() {
                    logic.isListStyle = !logic.isListStyle;
                    logic.update();
                  }),
                )
              ],
            ),
          );
        });
  }

  // ignore: non_constant_identifier_names
  Widget InitButton(
      ValueListenable valueListenable, String name, type, int params) {
    return ValueListenableBuilder(
        valueListenable: valueListenable,
        builder: (context, value, child) {
          return Container(
            height: 23.w,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            margin: EdgeInsets.only(right: 4.w),
            decoration: BoxDecoration(
                color: value == type
                    ? COLOR.hexColor('#D8201D')
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(11.5.w)),
            child: Text(
              name,
              style: TextStyle(
                  fontSize: 12.w,
                  color:
                      value == type ? Colors.white : COLOR.hexColor('#666666')),
            ),
          ).onOpaqueTap(() {
            if (params == 1) {
              if (value == type) return;
              logic.mark.value = type;
              logic.pagingController.refresh();
            }
            if (params == 2) {
              if (value == type) return;
              logic.tagsTitle.value = type;
              logic.pagingController.refresh();
            }
            if (params == 3) {
              if (value == type) return;
              logic.videoType.value = type;
              logic.pagingController.refresh();
            }
          });
        });
  }

  void showFilterSheet(BuildContext context, ValueCallback<String>? callBack) {
    // final context = buildContext; // 确保你在widget树中有合适的context访问权限
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 0, // 根据需要调整顶部位置
        right: 0, // 从右侧弹出
        child: Material(
          color: Colors.transparent,
          child: AnimatedPadding(
            // 使用AnimatedPadding来控制显示和隐藏动画
            padding: MediaQuery.of(context).viewInsets +
                EdgeInsets.only(right: _overlayEntry == null ? 1.0 : 0.0),
            // 控制初始隐藏状态
            duration: const Duration(milliseconds: 300),
            // 动画时长
            child: Row(
              children: [
                Container(
                  color: COLOR.black.withOpacity(0.4),
                  width: 98.w,
                  height: Get.height,
                ).onTap(() {
                  _overlayEntry!.remove();
                  _overlayEntry = null;
                }),
                Container(
                  width: 302.w,
                  // 宽度
                  height: MediaQuery.of(context).size.height,
                  // 高度，根据需要调整
                  padding: EdgeInsets.only(left: 20.w, top: kIsWeb ? 15 : 44.w),
                  color: const Color(0xff343439),
                  // 背景颜色
                  child: SingleChildScrollView(
                      child: Column(
                    children: [
                      Row(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '筛选',
                              style: TextStyle(
                                color: COLOR.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18.w,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Image.asset(
                            Assets.iconClose,
                            width: 18.w,
                          ).onTap(() {
                            _overlayEntry!.remove();
                            _overlayEntry = null;
                          }).marginRight(12.w)
                        ],
                      ).marginBottom(4.w),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 20.w,
                          height: 3.w,
                          decoration: BoxDecoration(
                              color: const Color(0xffdd001b),
                              borderRadius: BorderRadius.circular(3.r)),
                        ),
                      ),
                      SizedBox(height: 30.w),
                      Wrap(
                        spacing: 12.w,
                        runSpacing: 12.w,
                        children: logic.tags.value.map((e) {
                          return Builder(builder: (context) {
                            return Container(
                              alignment: Alignment.center,
                              width: 82.w,
                              height: 38.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.w),
                                color: logic.tagsTitle.value == e.tagsTitle
                                    ? const Color(0xfff62443)
                                    : const Color(0xff292933),
                              ),
                              child: Text(
                                "${e.tagsTitle}",
                                style: TextStyle(
                                  color: COLOR.white,
                                  fontSize: 13.w,
                                  fontWeight:
                                      logic.tagsTitle.value == e.tagsTitle
                                          ? FontWeight.bold
                                          : null,
                                ),
                              ),
                            ).onTap(() {
                              callBack?.call(e.tagsTitle ?? "");
                              _overlayEntry!.remove();
                              _overlayEntry = null;
                            });
                          });
                        }).toList(),
                      ),
                    ],
                  )),
                )
              ],
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_overlayEntry!); // 将Overlay插入到Overlay中显示
  }

  PreferredSize _buildBottom(BuildContext context) {
    return PreferredSize(
        preferredSize: Size.fromHeight(126.w),
        child: SizedBox(
          height: 125.w,
          child: Column(
            children: [
              Container(
                height: 1.0,
                color: COLOR.hexColor('#F0F0F0'),
              ),
              Column(
                children: [
                  Row(
                    children: logic.sortMark.map((v) {
                      return InitButton(
                          logic.mark, v['name'] as String, v['type'] as int, 1);
                    }).toList(),
                  ).paddingTop(14.w),
                  Obx(() => Container(
                      height: 23.w,
                      margin: EdgeInsets.symmetric(vertical: 20.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: ListView.builder(
                                itemCount: logic.tags.value.length,
                                controller: logic.horScrollCtr,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return Container(
                                    key: logic.itemKeys[index],
                                    child: InitButton(
                                        logic.tagsTitle,
                                        logic.tags.value[index].tagsTitle!,
                                        logic.tags.value[index].tagsTitle!,
                                        2),
                                  );
                                }),
                          ),
                          Image.asset(AppImagePath.home_icon_filter,
                                  width: 42.w, height: 16.w)
                              .onTap(() {
                            showFilterSheet(context, (value) {
                              logic.tagsTitle.value = value;
                              int index = logic.tags.value.indexWhere(
                                  (e) => e.tagsTitle == logic.tagsTitle.value);
                              logic.scrollToIndex(index);
                              logic.pagingController.refresh();
                            });
                          }).marginOnly(right: 14.w, left: 6.w),
                        ],
                      ))),
                  Row(
                    children: logic.videoTypes.map((v) {
                      return InitButton(logic.videoType, v['name'] as String,
                          v['type'] as int, 3);
                    }).toList(),
                  ),
                ],
              ).padding(EdgeInsets.only(left: 14.w))
            ],
          ),
        ));
  }
}
