import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/simple_data_keeper.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../http/api/api.dart';
import '../../../../model/station_model.dart';
import '../../../../model/video_base_model.dart';
import '../../../user_service.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/enum.dart';
import 'home_tab_base_controller.dart';

const _stationPageSize = 10;
const _videoPageSize = 20;
const _useObs = true;

abstract class HomeTabStationsWithBrushController
    extends HomeTabBaseCustomController with GetSingleTickerProviderStateMixin {
  HomeTabStationsWithBrushController(super.classify);

  static const sortTabs = ['最近更新', '最多观看', '最多收藏'];
  static const sortTabLatestIndex = 0;
  static const sortTabMostPlayedIndex = 1;
  static const sortTabMostLikeIndex = 2;
  static const sortTabDefaultIndex = sortTabLatestIndex;

  static int? _getSortTypeByIndex(int index) {
    return switch (index) {
      sortTabLatestIndex => VideoSortTypeEnum.latest,
      sortTabMostPlayedIndex => VideoSortTypeEnum.mostPlayed,
      sortTabMostLikeIndex => VideoSortTypeEnum.mostFav,
      _ => null,
    };
  }

  final stationKeeper = SimpleDataKeeper<StationModel>(_useObs);
  final videoKeeper = SimpleMapDataKeeper<int, VideoBaseModel>(_useObs);
  final videoTabIndex = sortTabDefaultIndex.obs;
  final videoLayout = VideoLayout.big.obs;
  late final TabController brustTabController;
  // ignore: non_constant_identifier_names
  var LLDVisible = false.obs;
  double? lastVisibleFraction;

  void checkShowVague() {
    final userService = Get.find<UserService>();
    LLDVisible.value =
        userService.isCanWatchDeepNetwork == false && classify.isVague;
  }

  void onTapBrustLayout() {
    if (videoLayout.value == VideoLayout.small) {
      videoLayout.value = VideoLayout.big;
    } else {
      videoLayout.value = VideoLayout.small;
    }
  }

  void onTapVideoTab(int index) {
    videoTabIndex.value = index;
    if (!videoKeeper.dataInited(index)) {
      FutureLoadingDialog(onLoad()).show();
    }
  }

  Future<IndicatorResult> onRefresh() async {
    final stations = await Api.fetchStationsByClassifyId(
      classifyId: classify.classifyId,
      page: Consts.pageFirst,
      pageSize: _stationPageSize,
    );
    if (stations == null) {
      return IndicatorResult.fail;
    }
    stationKeeper.onRefreshSuccess(
      stations,
      noMore: stations.length < _stationPageSize,
    );
    if (classify.brushMark && stationKeeper.noMore) {
      final tabIndex = videoTabIndex.value;
      final sortType = _getSortTypeByIndex(tabIndex);
      if (sortType == null) {
        return IndicatorResult.fail;
      }
      final videos = await Api.fetchBrushVideo(
        classifyId: classify.classifyId,
        page: Consts.pageFirst,
        pageSize: _videoPageSize,
        sortType: sortType,
      );
      if (videos == null) {
        return IndicatorResult.fail;
      }
      videoKeeper.onRefreshSuccess(
        tabIndex,
        videos,
        noMore: videos.length < _videoPageSize,
      );
    }
    return IndicatorResult.success;
  }

  Future<IndicatorResult> onLoad() async {
    if (stationKeeper.hasMore) {
      final stations = await Api.fetchStationsByClassifyId(
        classifyId: classify.classifyId,
        page: stationKeeper.page,
        pageSize: _stationPageSize,
      );
      if (stations == null) {
        return IndicatorResult.fail;
      }
      stationKeeper.onLoadSuccess(
        stations,
        noMore: stations.length < _stationPageSize,
      );
    }
    if (classify.brushMark && stationKeeper.noMore) {
      final tabIndex = videoTabIndex.value;
      final sortType = _getSortTypeByIndex(tabIndex);
      if (sortType == null) {
        return IndicatorResult.fail;
      }
      final videos = await Api.fetchBrushVideo(
        classifyId: classify.classifyId,
        page: videoKeeper.getPage(tabIndex),
        pageSize: _videoPageSize,
        sortType: sortType,
      );
      if (videos == null) {
        return IndicatorResult.fail;
      }
      videoKeeper.onLoadSuccess(
        tabIndex,
        videos,
        noMore: videos.length < _videoPageSize,
      );
      if (videoKeeper.noMore(tabIndex)) {
        return IndicatorResult.noMore;
      }
    }
    return IndicatorResult.success;
  }

  @override
  void onInit() {
    brustTabController = TabController(
      length: sortTabs.length,
      initialIndex: videoTabIndex.value,
      vsync: this,
    );
    super.onInit();
  }

  @override
  void onClose() {
    brustTabController.dispose();
    super.onClose();
  }
}
