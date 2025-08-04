import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/community_model.dart';

import '../../../../http/service/api_service.dart';
import '../../../../model/video_base_model.dart';

class LikedVideoController extends GetxController {
  final PagingController<int, VideoBaseModel> pagingController =
      PagingController(firstPageKey: 1);

  final list = <CommunityModel>[].obs;
  int page = 1;
  final _pageSize = 20;

  Future initListData(int pageKey) async {
    final videos = await httpInstance.get<VideoBaseModel>(
        url: 'video/userLikes',
        queryMap: {
          'pageSize': _pageSize,
          'videoMark': 1,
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

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
  }
}
