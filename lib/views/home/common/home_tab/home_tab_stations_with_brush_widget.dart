import 'dart:ui';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/station_base_cell/station_base_or_ad_cell.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_stations_with_brush_controller.dart';

abstract class HomeTabStationsWithBrushWidget extends HomeTabBaseWidget {
  HomeTabStationsWithBrushController get controller;

  const HomeTabStationsWithBrushWidget(
      {super.key, required super.controllerTag});

  Widget _buildTabBar() {
    final tabs = HomeTabStationsWithBrushController.sortTabs
        .map((e) => Tab(text: e))
        .toList();
    return TabBar(
      tabs: tabs,
      controller: controller.brustTabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      padding: EdgeInsets.zero,
      labelPadding: EdgeInsets.symmetric(horizontal: 9.w),
      indicator: EasyFixedIndicator(
        color: Styles.color.primary,
        width: 10.w,
        height: 3.w,
      ),
      indicatorPadding: EdgeInsets.only(bottom: 6.w),
      dividerHeight: 0,
      labelColor: Styles.color.primary,
      labelStyle: TextStyle(
        color: Styles.color.primary,
        fontSize: Styles.fontSize.s,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelColor: Styles.color.greyWhiteText,
      unselectedLabelStyle: TextStyle(
        fontSize: Styles.fontSize.s,
      ),
      onTap: controller.onTapVideoTab,
    );
  }

  Widget _buildLayout() {
    return Row(
      children: [
        Obx(
          () => Image.asset(
            controller.videoLayout.value == VideoLayout.small
                ? Assets.homeLayoutSmall
                : Assets.homeLayoutBig,
            width: 12.w,
            height: 11.w,
          ),
        ),
        SizedBox(width: 4.w),
        Text(
          '切换',
          style: TextStyle(
            color: Styles.color.greyBlackText,
            fontSize: Styles.fontSize.s,
          ),
        )
      ],
    ).onTap(controller.onTapBrustLayout);
  }

  Widget _buildTabBarRow() {
    return Stack(
      children: [
        Image.asset(
          Assets.homeCaiNiXiHuan,
          width: double.infinity,
          height: 46.w,
          fit: BoxFit.fitWidth,
        ),
        Positioned.fill(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(width: 75.w),
                  SizedBox(width: 200.w, child: _buildTabBar()),
                ],
              ),
              _buildLayout().baseMarginR,
            ],
          ),
        )
      ],
    );
  }

  Widget _buildSliverTabBarView() {
    return Obx(() {
      final data =
          controller.videoKeeper.getData(controller.videoTabIndex.value);
      final dataInited =
          controller.videoKeeper.dataInited(controller.videoTabIndex.value);
      const place = AdPlaceNameEnum.VIDEO_LIST_HORIZON;
      final interval = AdUtils.interval(place);

      final small = controller.videoLayout.value == VideoLayout.small;

      return HeightedGridView.sliver(
        crossAxisCount: small ? 2 : 1,
        itemCount: AdUtils.withAdLength(data.length, interval: interval),
        itemBuilder: (ctx, i) {
          final model = AdUtils.modelByBuildIndex(
            i,
            models: data,
            interval: interval,
            place: place,
          );
          return small
              ? VideoBaseOrAdCell.small(model)
              : VideoBaseOrAdCell.big(model);
        },
        rowSepratorBuilder: (ctx, i) => SizedBox(height: 14.w),
        rowCrossAxisAlignment: CrossAxisAlignment.start,
        noData: dataInited,
      );
    });
  }

  // 频道
  Widget _buildSliverStations() {
    return Obx(() {
      const place = AdPlaceNameEnum.STATION_INSERT;
      final interval = AdUtils.interval(place);
      final models = controller.stationKeeper.data;
      return NoDataSliverList.separated(
        itemCount: AdUtils.withAdLength(models.length, interval: interval),
        itemBuilder: (ctx, i) => StationOrInsertAdCell(
          model: AdUtils.modelByBuildIndex(
            i,
            models: models,
            interval: interval,
            place: place,
          ),
          padding: EdgeInsets.only(right: 14.w),
          classifyMark: controller.classify.mark,
        ).keepAlive,
        separatorBuilder: (ctx, index) => SizedBox(height: 20.w),
        noData: false,
      );
    });
  }

  List<Widget> headSilversBuilder(BuildContext context);

  Widget _buildTxt({required String content, bool? point = false}) {
    final color = point == true ? COLOR.hexColor("#DD001B") : Colors.white;
    return Text(
      content,
      style:
          TextStyle(color: color, fontSize: 17.w, fontWeight: FontWeight.w700),
    ).marginBottom(5.w);
  }

  Widget _buildBody(BuildContext context) {
    final List<Widget> children = [];
    children.add(const AdBanner.index().baseMarginHorizontal.sliver);
    children.add(SizedBox(height: 16.w).sliver);
    children.addAll(headSilversBuilder(context));
    children.add(SizedBox(height: 16.w).sliver);
    children.add(_buildSliverStations().sliverPaddingLeft(14.w));
    if (controller.classify.brushMark) {
      children.add(SizedBox(height: 16.w).sliver);
      children.add(_buildTabBarRow().sliver);
      children.add(SizedBox(height: 16.w).sliver);
      children.add(_buildSliverTabBarView().sliverPaddingHorizontal(14.w));
    }

    return Stack(
      children: [
        EasyRefresh.builder(
          onRefresh: controller.onRefresh,
          onLoad: controller.onLoad,
          refreshOnStart: true,
          childBuilder: (ctx, physics) {
            return CustomScrollView(
              physics: physics,
              slivers: children,
            );
          },
        ).marginOnly(top: 5.w),
        Obx(
          () => Positioned.fill(
            child: Visibility(
              visible: controller.LLDVisible.value,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                  color: Colors.black.withOpacity(0.5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildTxt(content: '禁区含有全球禁止流出的超稀缺资源,'),
                      _buildTxt(content: '真实强奸、缅北禁地、父奸幼女、'),
                      _buildTxt(content: '血腥战场、变态重口等百万罕见稀缺资源'),
                      _buildTxt(content: '仅对少量用户开放，内容绝对真实，'),
                      _buildTxt(content: '惨无人道，可能会引起不适！'),
                      _buildTxt(content: '内心弱小者谨慎进入！禁止分享传播!'),
                      _buildTxt(content: '内心弱小者谨慎进入！禁止分享传播!'),
                      _buildTxt(content: '马上开通“暗网一卡通”'),
                      _buildTxt(content: '即可获得观看禁区视频资格'),
                      SizedBox(height: 30.w),
                      _buildTxt(content: '点击开通'),
                      _buildTxt(content: '至尊卡', point: true),
                      _buildTxt(content: '开启无限观影'),
                    ],
                  ).onOpaqueTap(() => Get.toNamed(Routes.vip)),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!controller.classify.isVague) {
      return _buildBody(context);
    } else {
      return VisibilityDetector(
        key: Key(controllerTag),
        onVisibilityChanged: (info) {
          if (info.visibleFraction == controller.lastVisibleFraction) return;
          controller.lastVisibleFraction = info.visibleFraction;
          if (info.visibleFraction == 1.0) {
            controller.checkShowVague();
          }
        },
        child: _buildBody(context),
      );
    }
  }
}
