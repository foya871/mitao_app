import 'package:get/get.dart';

import '../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../http/api/api.dart';
import '../../../model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final int? sortType;
  final String? tagTitle;

  _DataKeeper({
    required this.tabKey,
    required this.sortType,
    required this.tagTitle,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchShortVideoDiscover(
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
      tagTitle: tagTitle,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;
}

class DouYinTabDiscoverController extends BaseRefreshDefaultTabController
    with StateMixin {
  static final specialTabs = ['最热', '最新'];
  static const tabIndexHot = 0;
  static const tabIndexLatest = 1;
  static int? getSortType(int tabIndex) {
    return switch (tabIndex) {
      tabIndexLatest => 1,
      tabIndexHot => 2,
      _ => null,
    };
  }

  List<String> tabs = [];

  String? getTagTitle(int tabIndex) {
    if (tabIndex >= specialTabs.length) {
      return tabs[tabIndex];
    }
    return null;
  }

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tabKey: tabKey,
      sortType: getSortType(key.index),
      tagTitle: getTagTitle(key.index),
    );
  }

  void fetchTags() async {
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchShortVideoDiscoverTags();
    if (resp == null) {
      change(null, status: RxStatus.error());
    } else {
      tabs = [...specialTabs, ...resp.map((e) => e.tagsTitle!)];
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    fetchTags();
    super.onInit();
  }
}
