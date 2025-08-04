import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/service/api_service.dart';

import '../../../model/community/community_topic_model.dart';

class JoinedGroupPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  // RxList<CommunityTopicModel> list = <CommunityTopicModel>[].obs;

  PagingController<int, CommunityTopicModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      getGroupList(pageKey);
    });
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getGroupList(1);
  }

  Future<IndicatorResult> getGroupList(int pageKey) async {
    try {
      final response = await httpInstance.get(
        url: 'topic/subscribe/list',
        queryMap: {
          'page': pageKey,
          'pageSize': 20,
        },
        complete: CommunityTopicModel.fromJson,
      );
      if (pageKey == 1) pagingController.itemList?.clear();
      final isLastPage = response.length < 20;
      if (response != null) {
        if (isLastPage) {
          pagingController.appendLastPage(response);
        } else {
          final nextPageKey = pageKey + 1;
          pagingController.appendPage(response, nextPageKey as int?);
        }
        return IndicatorResult.success;
      }
      return IndicatorResult.noMore;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> deleteItem({required String topicId}) async {
    try {
      final response = await httpInstance.post(
        url: 'topic/cancel/subscribe',
        body: {
          'id': topicId,
        },
      );
      if (response != null) {}
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
