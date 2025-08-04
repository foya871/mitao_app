/*
 * @Author: gehong
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/common_tag_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/novel/common/view/novel_grid_view.dart';
import 'package:mitao_app/views/novel/controllers/novel_details_page_controller.dart';

import '../../../generate/app_image_path.dart';

class NovelDetailsPage extends StatefulWidget {
  const NovelDetailsPage({super.key});

  @override
  State<StatefulWidget> createState() => _NovelDetailsPageState();
}

class _NovelDetailsPageState extends State<NovelDetailsPage> {
  final controller = Get.find<NovelDetailsPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        title: Obx(
          () => TextView(
            text: controller.novelDetailsModel.value.fictionTitle ?? "",
            overflow: TextOverflow.ellipsis,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              controller.isFavorited.value = !controller.isFavorited.value;
              controller.novelFavoriteOrCancel();
            },
            child: Container(
              margin: EdgeInsets.only(right: 14.w),
              child: Obx(
                () => Image.asset(
                  controller.isFavorited.value
                      ? 'assets/novel/ic_favorited.png'
                      : 'assets/novel/ic_favorite.png',
                  width: 86.w,
                  height: 26.h,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          ///能看进这里
          contentViews(),
          //不能观看
          _buildNoCanWatch(),
        ],
      ),
    );
  }

  contentViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      color: COLOR.color_FAF5DF,
      child: SingleChildScrollView(
        controller: controller.novelContentScrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 22.h),
            Container(
              width: double.infinity,
              alignment: Alignment.center,
              child: Obx(
                () => TextView(
                  text:
                      controller.novelChaptersDetailsModel.value.chapterTitle ??
                          "",
                  color: COLOR.color_333333,
                  fontSize: 16.w,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 17.h),
            Obx(
              () => ListView.builder(
                  controller: controller.novelContentScrollController,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.novelContents.length,
                  itemBuilder: (context, index) {
                    return TextView(
                      text: controller.novelContents.value[index],
                      color: COLOR.color_48382C,
                      fontSize: 14.w,
                    );
                  }),
            ),
            SizedBox(height: 24.h),
            //标签
            Obx(
              () => Wrap(
                spacing: 6.w,
                runSpacing: 13.h,
                children: controller.tags.value.map((hotTag) {
                  return _buildTagItem(hotTag);
                }).toList(),
              ),
            ),
            SizedBox(height: 30.h),
            //章节目录
            Container(
              height: 31.h,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        final double height =
                            MediaQuery.of(Get.context!).size.height * 2 / 3;
                        Get.bottomSheet(
                          isScrollControlled: true,
                          tableOfContents(height),
                        );
                      },
                      child: Image.asset(
                        AppImagePath.novel_ic_table_of_contents,
                      ),
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        //判断是否还有其他章节，有就下一章
                        if (controller.chapters.length >
                            controller.currentChapter.value + 1) {
                          controller.currentChapter.value++;
                          controller.getNovelChapterDetails();
                        }
                      },
                      child: Image.asset(
                        AppImagePath.novel_ic_next_chapte,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            //猜你喜欢
            Container(
              alignment: Alignment.centerLeft,
              child: TextView(
                text: '猜你喜欢',
                fontSize: 16.w,
                color: COLOR.color_48382C,
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Obx(
                () => NovelGridView(
                  controller.recommends.value,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///不能观看
  _buildNoCanWatch() {
    return Obx(
      () => controller.novelChaptersDetailsModel.value.canWatch != true
          ? Positioned(
              top: 0,
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 71.h,
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                alignment: Alignment.bottomCenter,
                padding: EdgeInsets.only(bottom: 13.w),
                child: GestureDetector(
                  onTap: () async {
                    if (controller.currentChapterFeeType.value == 2) {
                      controller.novelBuy();
                    } else {
                      Get.toNamed(Routes.vip);
                    }
                  },
                  child: Obx(() {
                    return Container(
                      width: 164.w,
                      height: 36.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              controller.currentChapterFeeType.value == 2
                                  ? AppImagePath.novel_novel_gold_bg
                                  : AppImagePath.novel_novel_vip_bg),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.circular(23.w),
                      ),
                      alignment: Alignment.center,
                      child: TextView(
                        text: controller.currentChapterFeeType.value == 2
                            ? "支付${controller.novelChaptersDetailsModel.value.price ?? 0}金币观看"
                            : "开通会员免费看",
                        fontSize: 15.w,
                        color: Colors.white,
                      ),
                    );
                  }),
                ),
              ),
            )
          : SizedBox.shrink(),
    );
  }

  Widget _buildTagItem(CommonTagModel model) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          Routes.novel_search_result,
          arguments: {
            "searchType": "hotTag",
            "searchArguments": model.title,
            "searchHotTagId": model.tagId,
          },
        );
      },
      child: Container(
        height: 29.h,
        margin: EdgeInsets.only(right: 15.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              AppImagePath.novel_ic_tag,
              width: 13.w,
              height: 13.w,
            ),
            SizedBox(width: 4.w),
            TextView(
              text: model.title ?? "",
              fontSize: 13.w,
              color: COLOR.randomColor(),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  ///目录
  tableOfContents(double height) {
    return Container(
      width: double.infinity,
      height: height,
      color: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 25.h,
            margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
            child: Row(
              children: [
                Expanded(
                  child: TextView(
                    text: controller.novelDetailsModel.value.fictionTitle ?? "",
                    fontSize: 18.w,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                InkWell(
                  onTap: () {
                    controller.scrollController.animateTo(
                      controller.scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  },
                  child: Container(
                    child: Row(
                      children: [
                        Image.asset(
                          AppImagePath.novel_ic_to_bottom,
                          width: 13.w,
                          height: 13.w,
                        ),
                        SizedBox(width: 4.w),
                        TextView(
                          text: "去底部",
                          fontSize: 12.w,
                          color: COLOR.color_F52443,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(
              () => ListView.builder(
                controller: controller.scrollController,
                shrinkWrap: true,
                itemCount: controller.chapters.value.length,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () async {
                      controller.currentChapter.value = index;
                      SmartDialog.showLoading(msg: '加载中...');
                      await controller.getNovelChapterDetails();
                      Get.back();
                    },
                    child: Container(
                      height: 48.h,
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Row(
                        children: [
                          TextView(
                            text:
                                controller.chapters.value[index].chapterTitle ??
                                    "",
                            fontSize: 13.w,
                            color: index == controller.currentChapter.value
                                ? COLOR.color_F52443
                                : COLOR.color_666666,
                          ),
                          SizedBox(width: 5.w),
                          controller.chapters.value[index].feeType == 2
                              ? Container(
                                  width: 38.w,
                                  height: 18.w,
                                  decoration: BoxDecoration(
                                    image: const DecorationImage(
                                      image: AssetImage(
                                          AppImagePath.novel_novel_gold_buy_bg),
                                      fit: BoxFit.cover,
                                    ),
                                    borderRadius: BorderRadius.circular(23.w),
                                  ),
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        AppImagePath.novel_icon_gold,
                                        width: 12.w,
                                        height: 12.w,
                                      ),
                                      SizedBox(width: 3.w),
                                      TextView(
                                        text:
                                            "${controller.chapters.value[index].price}",
                                        fontSize: 10.w,
                                        color: COLOR.white,
                                      )
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
