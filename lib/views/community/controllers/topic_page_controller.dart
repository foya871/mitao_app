import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/community_topic_model.dart';

const _pageSize = 10;

class TopicPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final topics = <CommunityTopicModel>[].obs;
  var topic = ''.obs;

  void changeTopic(String str) {
    topic.value = str;
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.getTopicList(
      page: page,
      pageSize: _pageSize,
    );
    if (resp == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final resp = await Api.getTopicList(
      page: page,
      pageSize: _pageSize,
    );
    if (resp == null) {
      return IndicatorResult.fail;
    }

    _addList(resp);
    if (resp.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<CommunityTopicModel>? list) {
    topics.clear();
    _addList(list);
  }

  void _addList(List<CommunityTopicModel>? list) {
    if (null != list && list.isNotEmpty) {
      topics.addAll(list);
    }
  }
}
