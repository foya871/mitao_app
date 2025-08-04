import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/novel/novel_model.dart';

import '../../../utils/logger.dart';

class NovelSearchResultPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final getArguments = Get.arguments;
  String pageType = '';
  var searchArgument = "".obs;
  var hotTagId = 0.obs;
  TextEditingController searchTextController = TextEditingController();
  RxList<NovelModel> novelLists = <NovelModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    await loadNovelList(isRefresh: true);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return await loadNovelList(isRefresh: false);
  }

  void initData() {
    pageType = getArguments["searchType"];
    searchArgument.value = getArguments['searchArguments'];
    if (pageType == 'hotTag') {
      hotTagId.value = getArguments['searchHotTagId'];
    } else {
      searchTextController.text = searchArgument.value;
    }
    loadNovelList(isRefresh: true);
  }

  Future<IndicatorResult> loadNovelList({required bool isRefresh}) async {
    try {
      final response = await _searchNovels(isRefresh: isRefresh);
      if (response == null || response.isEmpty) {
        return IndicatorResult.noMore;
      }
      if (isRefresh) {
        novelLists.clear();
        novelLists.assignAll(response);
      } else {
        novelLists.addAll(response);
      }
      return IndicatorResult.success;
    } catch (e) {
      logger.d("Error loading novel list: $e");
      return IndicatorResult.fail;
    }
  }

  Future<List<NovelModel>?> _searchNovels({required bool isRefresh}) async {
    try {
      if (isRefresh) {
        resetPage();
      } else {
        incPage();
      }
      SmartDialog.showLoading(msg: '加载中...');
      if (pageType == "Keywords") {
        final response = await Api.searchNovelsByKeyWord(
            searchWord: searchArgument.value, page: page);
        SmartDialog.dismiss();
        if (response != null) {
          return response;
        }
      } else {
        final response = await Api.searchNovelsByHotWordTags(
            tagId: hotTagId.value, page: page);
        SmartDialog.dismiss();
        if (response != null) {
          return response;
        }
      }
    } catch (e) {
      SmartDialog.dismiss();
      logger.d("Error fetching novel rankings: $e");
    }
  }
}
