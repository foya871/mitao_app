import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/mine/share_record_model.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:get/get.dart';

const _pageSize = 10;

class ShareRecordController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final us = Get.find<UserService>();
  final list = <ShareRecordModel>[].obs;
  var inviteUserNum = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _getUserInfo();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.getShareRecordList(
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
    final resp = await Api.getShareRecordList(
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

  get userInfo => us.user;
  Future _getUserInfo() async {
    await us.updateAPIUserInfo();
    inviteUserNum = userInfo.inviteUserNum;
  }

  void _setList(List<ShareRecordModel>? list) {
    this.list.clear();
    _addList(list);
  }

  void _addList(List<ShareRecordModel>? list) {
    if (null != list && list.isNotEmpty) {
      this.list.addAll(list);
    }
  }
}
