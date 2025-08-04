import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/blogger/blogger_models.dart';
import 'package:tuple/tuple.dart';

class BloggerController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController;

  final bloggers = <BloggerModel>[].obs;

  final EasyRefreshController refreshController = EasyRefreshController();
  var page = 1;

  final List<Tuple2<String, bool>> tabs = const [
    Tuple2("热门博主", true),
    Tuple2("萌新博主", false),
  ];
  final RxInt index = 0.obs;

  Map<bool, PagingController<int, BloggerModel>> pagingControllers = {
    true: PagingController(firstPageKey: 1),
    false: PagingController(firstPageKey: 1),
  };

  Map<bool, int> pageIndexes = {
    true: 1,
    false: 1,
  };

  void fetchBloggerList({required bool isRefresh, required bool type}) async {
    if (!pagingControllers.containsKey(type)) return;

    if (isRefresh) {
      pageIndexes[type] = 1;
      pagingControllers[type]!.refresh();
    }

    final resp = await Api.fetchBloggerList(
        hot: type, page: pageIndexes[type]!, pageSize: 20);
    if (resp == null) {
      return;
    }
    if (resp.isNotEmpty) {
      pagingControllers[type]!.appendPage(resp, pageIndexes[type]!);
      pageIndexes[type] = pageIndexes[type]! + 1;
    } else {
      pagingControllers[type]!.appendLastPage([]);
    }
  }

  attentionUser(BloggerModel blogger) async {
    final resp = await Api.toogleAttentionUser(blogger.userId,
        attention: blogger.isAttention);
    if (!resp) return;
    updateBloggerAttention(blogger);
  }

  void updateBloggerAttention(BloggerModel blogger) {
    final pagingController = pagingControllers[tabController.index == 0];
    if (pagingController == null) return;

    final currentItems = pagingController.itemList;
    if (currentItems == null) return;

    final index = currentItems.indexWhere((item) {
      return item.userId == blogger.userId;
    });

    if (index >= 0) {
      final updatedItems = List<BloggerModel>.from(currentItems);
      final blogger = currentItems[index];
      blogger.isAttention = !blogger.isAttention;
      updatedItems[index] = blogger;

      // 替换页面数据，注意保留分页状态
      final nextPageKey = pageIndexes[tabController.index == 0];
      pagingController.value = PagingState(
        itemList: updatedItems,
        nextPageKey: nextPageKey,
        error: null,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
  }
}
