import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/enum.dart';
import 'home_tab_base_controller.dart';

const _pageSize = 20;
const _userObs = true;

class _TabData extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final int classifyId;
  final BaseRefreshTabIndexKey tabKey;

  _TabData({
    required this.classifyId,
    required this.tabKey,
  });

  @override
  bool get useObs => _userObs;

  int? _getSortTypeByIndex(int index) {
    return switch (index) {
      HomeTabVideosWithSortingController.sortTabLatestIndex =>
        VideoSortTypeEnum.latest,
      HomeTabVideosWithSortingController.sortTabMostPlayedIndex =>
        VideoSortTypeEnum.mostPlayed,
      HomeTabVideosWithSortingController.sortTabMostLikeIndex =>
        VideoSortTypeEnum.mostFav,
      _ => null,
    };
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final sortType = _getSortTypeByIndex(tabKey.index);
    if (sortType == null) return null;
    return Api.fetchVideosByClassifyId(
      classifyId: classifyId,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }
}

abstract class HomeTabVideosWithSortingController
    extends HomeTabBaseShareTabContorller
    with GetSingleTickerProviderStateMixin {
  HomeTabVideosWithSortingController(super.classify) : super(enableJump: false);

  static const sortTabs = ['最近更新', '最多观看', '最多收藏'];
  static const sortTabLatestIndex = 0;
  static const sortTabMostPlayedIndex = 1;
  static const sortTabMostLikeIndex = 2;

  late TabController tabController;
  final videoLayout = VideoLayout.small.obs; // home 中生效

  @override
  bool get useObs => _userObs;

  @override
  BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> initDataKeeper(
      BaseRefreshTabKey tabKey) {
    return _TabData(
      classifyId: classify.classifyId,
      tabKey: tabKey as BaseRefreshTabIndexKey,
    );
  }

  void onTapLayout() {
    if (videoLayout.value == VideoLayout.small) {
      videoLayout.value = VideoLayout.big;
    } else {
      videoLayout.value = VideoLayout.small;
    }
  }

  bool isCurrentIndex(int index) {
    final c = currentTabKey as BaseRefreshTabIndexKey;
    return c.index == index;
  }

  List<VideoBaseModel> getVideosByIndex(int index) {
    return getData<VideoBaseModel>(BaseRefreshTabIndexKey(index));
  }

  @override
  void onInit() {
    tabController = TabController(length: sortTabs.length, vsync: this);
    tabController.addListener(() {
      if (tabController.indexIsChanging) return;
      onTabChange(BaseRefreshTabIndexKey(tabController.index));
    });
    currentTabKey = BaseRefreshTabIndexKey(tabController.index);
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
