import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import '../../../../http/api/api.dart';
import '../../../../model/blogger/blogger_video_collection.dart';
import 'home_tab_videos_with_sorting_controller.dart';

class HomeTabVideosWithSortingCollectionsController
    extends HomeTabVideosWithSortingController {
  HomeTabVideosWithSortingCollectionsController(super.classify);

  final collections = <BloggerVideoCollectionModel>[].obs;

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final collectionFuture =
        Api.fetchBloggerVideoCollectionByClassifyId(classify.classifyId);
    final refreshFuture = super.onRefresh(checkNoMore);
    final collections = await collectionFuture;
    if (collections != null) {
      this.collections.value = collections;
    }
    return refreshFuture;
  }
}
