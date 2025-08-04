import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/novel/novel_hot_tag_model.dart';
import 'package:mitao_app/model/novel/novel_model.dart';

import '../../../utils/logger.dart';

class NovelSearchPageController extends BaseRefreshController
    with BaseRefreshPageCounter, GetSingleTickerProviderStateMixin {
  RxList<NovelHotTagModel> hotTags = <NovelHotTagModel>[].obs;

  late final TabController tabController;
  TextEditingController searchTextController = TextEditingController();

  final List<Tab> tabs = const [
    Tab(text: '本周最热'),
    Tab(text: '本月最热'),
    Tab(text: '上月最热'),
  ];

  RxList<NovelModel> weeklyRanking = <NovelModel>[].obs;
  RxList<NovelModel> monthlyRanking = <NovelModel>[].obs;
  RxList<NovelModel> lastWeeklyRanking = <NovelModel>[].obs;

  int pageIndexWeekly = 1;
  int pageIndexMonthly = 1;
  int pageIndexLastMonthly = 1;

  @override
  void onInit() {
    super.onInit();
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 1);
    initHttpDatas();
  }

  Future<void> initHttpDatas() async {
    SmartDialog.showLoading(msg: '加载中...');
    await getHotTag();
    await getNovelRankings(isRefresh: true, rankType: 1);
    await getNovelRankings(isRefresh: true, rankType: 2);
    await getNovelRankings(isRefresh: true, rankType: 3);
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    int currentTabIndex = tabController.index;
    await getNovelRankings(isRefresh: true, rankType: currentTabIndex + 1);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    int currentTabIndex = tabController.index;
    await getNovelRankings(isRefresh: false, rankType: currentTabIndex + 1);
    return IndicatorResult.success;
  }

  Future<void> getHotTag() async {
    try {
      final response = await Api.getNovelHotTag();
      if (response != null) {
        hotTags.assignAll(response);
      }
    } catch (e) {
      logger.d("Error fetching hot tags: $e");
    }
  }

  Future<void> getNovelRankings(
      {required bool isRefresh, required int rankType}) async {
    if (isRefresh) {
      _resetPageIndex(rankType);
    } else {
      _incrementPageIndex(rankType);
    }
    try {
      final response = await Api.getNovelRankingsList(
        rankType: rankType,
        page: isRefresh ? 1 : _getCurrentPageIndex(rankType),
      );
      if (response != null) {
        _updateRanking(response, rankType, isRefresh);
      }
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      logger.d("Error fetching novel rankings: $e");
    }
  }

  void _resetPageIndex(int rankType) {
    if (rankType == 1)
      pageIndexWeekly = 1;
    else if (rankType == 2)
      pageIndexMonthly = 1;
    else if (rankType == 3) pageIndexLastMonthly = 1;
  }

  void _incrementPageIndex(int rankType) {
    if (rankType == 1)
      pageIndexWeekly++;
    else if (rankType == 2)
      pageIndexMonthly++;
    else if (rankType == 3) pageIndexLastMonthly++;
  }

  int _getCurrentPageIndex(int rankType) {
    if (rankType == 1) return pageIndexWeekly;
    if (rankType == 2) return pageIndexMonthly;
    return pageIndexLastMonthly;
  }

  void _updateRanking(List<NovelModel> response, int rankType, bool isRefresh) {
    if (rankType == 1) {
      isRefresh
          ? weeklyRanking.assignAll(response)
          : weeklyRanking.addAll(response);
    } else if (rankType == 2) {
      isRefresh
          ? monthlyRanking.assignAll(response)
          : monthlyRanking.addAll(response);
    } else if (rankType == 3) {
      isRefresh
          ? lastWeeklyRanking.assignAll(response)
          : lastWeeklyRanking.addAll(response);
    }
  }

  @override
  void dispose() {
    searchTextController.dispose();
    tabController.dispose();
    super.dispose();
  }
}
