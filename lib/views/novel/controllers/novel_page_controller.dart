import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/novel/novel_classify_model.dart';
import 'package:mitao_app/model/novel/novel_model.dart';
import 'package:mitao_app/model/novel/novel_tag_model.dart';

import '../../../utils/logger.dart';

class NovelPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  RxList<NovelClassifyModel> classifys = <NovelClassifyModel>[].obs;
  RxList<String> sortings = ['最新', '最热', '最多收藏'].obs;
  RxList<String> spaces = ['长篇', '短篇'].obs;
  RxList<NovelTagModel> tags = <NovelTagModel>[].obs;

  //记录选中状态
  var selectedClassify = (-1).obs; // 分类
  var selectedSorting = 0.obs; // 排序
  // var selectedSpace = (-1).obs; // 篇幅
  // var selectedTag = <int>[].obs; // 标签

  //需要传给后台的值
  int? currentClassifyId;
  int? currentSortingId;

  // int? currentSpaceId;
  // List<int>? currentTagsId = [];

  RxList<NovelModel> novelLists = <NovelModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    initHttpDatas(); // Initialize data
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    return await loadNovelList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return await loadNovelList(isRefresh: false);
  }

  Future<void> initHttpDatas() async {
    SmartDialog.showLoading(msg: '加载中...');
    await Future.wait([
      getClassifys(),
      // getTags(),
      loadNovelList(isRefresh: true),
    ]);
  }

  Future<IndicatorResult> loadNovelList({required bool isRefresh}) async {
    try {
      if (isRefresh) {
        resetPage();
      } else {
        incPage();
      }
      await _getNovelList(isRefresh: isRefresh);
      SmartDialog.dismiss();
      return novelLists.isEmpty
          ? IndicatorResult.noMore
          : IndicatorResult.success;
    } catch (e) {
      SmartDialog.dismiss();

      logger.d("Error loading novel list: $e");
      return IndicatorResult.fail;
    }
  }

  ///获取分类
  Future<void> getClassifys() async {
    try {
      final response = await Api.getNovelClassifts();
      if (response != null) {
        classifys.assignAll(response); // Use assignAll for better performance
      }
    } catch (e) {
      logger.d("Error fetching classifys: $e");
    }
  }

  /// 获取标签
  Future<void> getTags() async {
    try {
      final response = await Api.getNoveltags();
      if (response != null) {
        tags.assignAll(response); // Use assignAll for better performance
      }
    } catch (e) {
      logger.d("Error fetching tags: $e");
    }
  }

  /// 获取小说列表
  Future<void> _getNovelList({required bool isRefresh}) async {
    try {
      final response = await Api.getNovelList(
        classId: currentClassifyId,
        orderType: currentSortingId,
        // fictionSpace: currentSpaceId,
        // tagIds: currentTagsId,
        page: page,
      );

      if (response != null) {
        if (isRefresh) {
          novelLists.clear();
          novelLists.assignAll(response); // 使用 assignAll 替换内容
        } else {
          novelLists.addAll(response); // 追加内容
        }
      }
    } catch (e) {
      logger.d("Error fetching novel list: $e");
    }
  }
}
