import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/mine/record_model.dart';
import 'package:get/get.dart';

const _pageSize = 10;

class RechargeRecordController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final list = <RecordModel>[].obs;

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.getGoldRecordList(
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
    final resp = await Api.getGoldRecordList(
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

  void _setList(List<RecordModel>? list) {
    this.list.clear();
    _addList(list);
  }

  void _addList(List<RecordModel>? list) {
    if (null != list && list.isNotEmpty) {
      this.list.addAll(list);
    }
  }
}
