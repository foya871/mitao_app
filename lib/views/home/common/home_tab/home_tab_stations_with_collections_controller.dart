import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import '../../../../http/api/api.dart';
import '../../../../model/blogger/blogger_video_collection.dart';
import 'home_tab_stations_with_brush_controller.dart';

class HomeTabStationsWithCollectionsController
    extends HomeTabStationsWithBrushController {
  HomeTabStationsWithCollectionsController(super.classify);

  final collections = <BloggerVideoCollectionModel>[].obs;

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final collectionFuture =
        Api.fetchBloggerVideoCollectionByClassifyId(classify.classifyId);
    final refreshFuture = super.onRefresh();
    final collections = await collectionFuture;
    if (collections != null) {
      this.collections.clear();
      this.collections.addAll(collections);
    }
    return refreshFuture;
  }
}
