/*
 * @Author: wangdazhuang
 * @Date: 2024-10-16 22:37:51
 * @LastEditTime: 2024-10-19 14:30:31
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/mine/message_center/controllers/system_notifications_page_controller.dart
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/model/mine/system_notice_model.dart';

import '../../../../http/api/api.dart';

class SystemNotificationsPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final _pageSize = 30;
  List<SystemNoticeModel> items = List<SystemNoticeModel>.of([]);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.fetchSystemNotice(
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
    final resp = await Api.fetchSystemNotice(page: page, pageSize: _pageSize);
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

  void _setList(List<SystemNoticeModel>? list) {
    items.clear();
    _addList(list);
  }

  void _addList(List<SystemNoticeModel>? list) {
    if (null != list && list.isNotEmpty) {
      items.addAll(list);
      update();
    }
  }
}
