import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/community_model.dart';

class CommunityListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final int dataType;
  final int userId;
  final String topic;

  CommunityListPageController({
    required this.dataType,
    required this.userId,
    required this.topic,
  });

  final _pageSize = 10;
  List<CommunityModel> communityList = List<CommunityModel>.of([]);

  @override
  void onInit() {
    onRefresh();
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    List<CommunityModel>? resp;
    if (dataType == 1) {
      resp = await Api.getPersonDynamicList(
        userId: userId,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 2) {
      resp = await Api.getTopicDynamicList(
        topic: topic,
        loadType: 2,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 3) {
      resp = await Api.getTopicDynamicList(
        topic: topic,
        loadType: 1,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 4) {
      resp = await Api.getRankDynamicList();
    }

    if (resp == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    List<CommunityModel>? resp;
    if (dataType == 1) {
      resp = await Api.getPersonDynamicList(
        userId: userId,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 2) {
      resp = await Api.getTopicDynamicList(
        topic: topic,
        loadType: 2,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 3) {
      resp = await Api.getTopicDynamicList(
        topic: topic,
        loadType: 1,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 4) {
      resp = await Api.getRankDynamicList();
    }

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

  void _setList(List<CommunityModel>? list) {
    communityList.clear();
    _addList(list);
  }

  void _addList(List<CommunityModel>? list) {
    if (null != list && list.isNotEmpty) {
      communityList.addAll(list);
      update([dataType]);
    }
  }
}
