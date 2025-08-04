import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/ImageView.dart';
import '../../../../components/app_bar/extend_transparent_app_bar.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../../components/divider/default_divider.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_actress_base_cell.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/extension.dart';
import '../../controllers/content/content_actress_detail_page_controller.dart';

class ContentActressDetailPage
    extends GetView<ContentActressDetailPageController> {
  const ContentActressDetailPage({super.key});

  Widget _buildBlurImage(double height) {
    return Stack(
      children: [
        Obx(
          () => ImageView(
            src: controller.detail.value.headImg,
            width: 1.sw,
            height: height,
          ),
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Styles.color.transparent),
          ),
        )
      ],
    );
  }

  Widget _buildAttention() {
    return Obx(() {
      final detail = controller.detail.value;
      final isAttention = detail.isAttention;
      final text = isAttention ? '已关注' : '关注';
      return EasyButton(
        text,
        textStyle: TextStyle(
            fontSize: Styles.fontSize.s, color: Styles.color.whiteText),
        backgroundColor: isAttention ? null : Styles.color.primaryLight,
        borderRadius: Styles.borderRadius.xl,
        borderColor: isAttention ? Styles.color.whithBg : null,
        width: 60.w,
        height: 23.w,
        onTap: controller.toogleAttention,
      );
    });
  }

  Widget _buildProfile() {
    return Obx(
      () => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          height: 70.w,
          width: 1.sw,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                children: [
                  ImageView(
                    src: controller.detail.value.headImg,
                    width: 70.w,
                    height: 70.w,
                    borderRadius: Styles.borderRadius.m,
                  ),
                  SizedBox(width: 8.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.w),
                      Text(
                        controller.detail.value.contentName,
                        style: TextStyle(
                          color: Styles.color.whiteText,
                          fontSize: Styles.fontSize.m,
                        ),
                      ),
                      SizedBox(height: 8.w),
                      Row(
                        children: [
                          Text('作品：${controller.detail.value.videoNum}'),
                          SizedBox(width: 10.w),
                          const Text('|'),
                          SizedBox(width: 10.w),
                          Text('粉丝：${controller.detail.value.fakeBuNum}'),
                        ],
                      )
                    ],
                  )
                ],
              ),
              _buildAttention(),
            ],
          ),
        ),
        SizedBox(height: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: _buildInfo(),
        )
      ]),
    );
  }

  Widget _buildInfo() {
    return Obx(() => Text(
          controller.detail.value.info,
          style: TextStyle(fontSize: Styles.fontSize.sm),
        ));
  }

  Widget _buildTabBar() {
    return TabBar(
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      labelColor: Styles.color.primary,
      labelStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: Styles.fontSize.sm,
      ),
      unselectedLabelColor: Styles.color.greyWhiteText,
      unselectedLabelStyle: TextStyle(fontSize: Styles.fontSize.sm),
      indicator: EasyFixedIndicator(
        color: Styles.color.primary,
        width: 10.w,
        height: 3.w,
        borderRadius: Styles.borderRadius.s,
      ),
      indicatorPadding: EdgeInsets.only(bottom: -3.w),
      indicatorWeight: 0,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerHeight: 0,
      tabs: ContentActressDetailPageController.sortTypeTabs
          .map((e) => Text(e.item1))
          .toList(),
    );
  }

  Widget _buildTabVarView(BuildContext context) {
    final tabViews = ContentActressDetailPageController.sortTypeTabs.mapIndexed(
      (i, e) {
        final tabKey = BaseRefreshTabIndexKey(i);
        return Container(
          child: BaseRefreshTabWidget(
            controller,
            tabKey: tabKey,
            child: MediaQuery.removePadding(
              removeTop: true,
              context: context,
              child: Obx(
                () {
                  final data = controller.getData(tabKey);
                  return HeightedGridView(
                    crossAxisCount: 2,
                    itemCount: data.length,
                    itemBuilder: (ctx, index) =>
                        VideoActressBaseCell.small(data[index]),
                    noData: controller.dataInited(tabKey),
                    rowCrossAxisAlignment: CrossAxisAlignment.start,
                    rowSepratorBuilder: (ctx, i) => SizedBox(height: 14.w),
                  );
                },
              ),
            ),
          ).baseMarginHorizontal,
        ).keepAlive;
      },
    ).toList();
    return TabBarView(children: tabViews);
  }

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = ScreenUtil().statusBarHeight;
    final blurImageHeight = 145.w + statusBarHeight;
    final whiteBgLayerStart = blurImageHeight - 5.w;
    final infoLayerStart = blurImageHeight - 40.w;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: ExtendTransparentAppBar(),
      body: DefaultTabController(
        length: ContentActressDetailPageController.sortTypeTabs.length,
        child: Stack(
          children: [
            SizedBox.expand(
              child: _buildBlurImage(blurImageHeight),
            ),
            Positioned.fill(
              top: whiteBgLayerStart,
              child: Container(color: Styles.color.whithBg),
            ),
            Positioned.fill(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: infoLayerStart),
                  _buildProfile(),
                  DefaultDivider(marginVertical: 15.w, marginHorizontal: 14.w),
                  _buildTabBar(),
                  SizedBox(height: 14.w),
                  Expanded(child: _buildTabVarView(context))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
