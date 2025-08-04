import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/model/mine/group_members_model.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/service/api_service.dart';

const _pageSize = 20;

class GroupMembersSuccessController extends BaseRefreshController
    with BaseRefreshPageCounter {
  RxList<GroupMembersModel> list = <GroupMembersModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    getMembers();
  }

  Future<List<GroupMembersModel>?> getMembers() async {
    try {
      final response = await httpInstance.get(
          url: 'group/history',
          queryMap: {
            'page': page,
            'pageSize': _pageSize,
          },
          complete: GroupMembersModel.fromJson);
      return response ?? [];
    } catch (_) {
      return null;
    }
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await getMembers();
    if (resp == null) {
      return IndicatorResult.none;
    }
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    final resp = await getMembers();
    if (resp == null) {
      return IndicatorResult.fail;
    }

    _addList(resp);
    if (resp.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    return IndicatorResult.success;
  }

  void _setList(List<GroupMembersModel>? list) {
    this.list.clear();
    _addList(list);
  }

  void _addList(List<GroupMembersModel>? list) {
    if (null != list && list.isNotEmpty) {
      this.list.addAll(list);
    }
  }
}
