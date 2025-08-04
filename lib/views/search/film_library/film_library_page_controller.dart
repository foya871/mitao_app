import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/tag/classify_tags_model.dart';
import '../../../model/video_base_model.dart';

class FilmLibraryPageController extends GetxController {
  final sortMark = [
    {'type': 0, 'name': '综合排序'},
    {'type': 1, 'name': '播放最多'},
    {'type': 2, 'name': '收藏最多'},
    {'type': 3, 'name': '最新上架'},
  ];
  final videoTypes = [
    {'type': 0, 'name': '全部类型'},
    {'type': 2, 'name': '金币'},
    {'type': 1, 'name': 'VIP'},
  ];

  Rx<List<Tags>> tags = Rx<List<Tags>>([]);
  var tag = Tags.fromJson({'tagsTitle': '全部标签', 'tagsId': 0});
  ValueNotifier<int> mark = ValueNotifier(0);
  ValueNotifier<int> videoType = ValueNotifier(0);
  ValueNotifier<String> tagsTitle = ValueNotifier('全部标签');
  var itemKeys = [];

  var isListStyle = false;

  final _pageSize = 20;
  final scrollController = ScrollController();
  final horScrollCtr = ScrollController();
  final PagingController<int, VideoBaseModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onReady() {
    fetchAllTags();
    super.onReady();
  }

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
  }

  Future fetchAllTags() async {
    final r = await Api.fetchAllVideoTags(1);
    if (r != null) {
      tags.value = [tag, ...r];
      itemKeys = List.generate(tags.value.length, (index) => GlobalKey());
    }
  }

  Future initListData(int pageKey) async {
    final videos = await httpInstance.get<VideoBaseModel>(
        url: '/video/queryVideoHouse',
        queryMap: {
          'pageSize': _pageSize,
          'sortMark': mark.value > 0 ? mark.value : null,
          'videoType': videoType.value > 0 ? videoType.value : null,
          'tagsTitle': tagsTitle.value == '全部标签' ? null : tagsTitle.value,
          'page': pageKey,
        },
        complete: VideoBaseModel.fromJson);
    final isLastPage = videos.length < _pageSize;
    if (isLastPage) {
      pagingController.appendLastPage(videos);
    } else {
      final nextPageKey = pageKey + 1;
      pagingController.appendPage(videos, nextPageKey as int?);
    }
  }

  void scrollToIndex(int index) {
    final key = itemKeys[index];
    final context = key.currentContext;
    if (context == null) return;

    final box = context.findRenderObject() as RenderBox;
    final position = horScrollCtr.position;

    // 计算item在ListView中的相对位置
    final itemOffset = box.localToGlobal(Offset.zero).dx - 14.w; // 14.w为左边距
    final itemWidth = box.size.width;
    final viewportWidth = position.viewportDimension;

    debugPrint("scrollToIndex position.pixels=${position.pixels} "
        "itemWidth=$itemWidth, itemOffset=$itemOffset, viewportWidth = $viewportWidth");

    // 计算需要的滚动量
    double targetOffset;

    if (itemOffset < 0) {
      // item在左侧不可见区域
      targetOffset = position.pixels + itemOffset;
      debugPrint("scrollToIndex itemOffset=$itemOffset, ");
    } else if (itemOffset + itemWidth > viewportWidth) {
      // item在右侧不可见区域
      targetOffset = position.pixels + (itemOffset + itemWidth - viewportWidth);
      debugPrint("scrollToIndex targetOffset=$targetOffset");
    } else {
      // item已经在可见区域
      return;
    }

    horScrollCtr.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
    pagingController.dispose();
    horScrollCtr.dispose();
  }
}
