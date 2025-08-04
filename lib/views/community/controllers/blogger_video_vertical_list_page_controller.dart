import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/pay/play_list_model.dart';

class BloggerVideoVerticalListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final int dataType;
  final int userId;

  BloggerVideoVerticalListPageController({
    required this.dataType,
    required this.userId,
  });

  final _pageSize = 10;
  List<PlayListModel> videoList = List<PlayListModel>.of([]);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.getPlaylist(
      type: dataType,
      userId: userId,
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
    final resp = await Api.getPlaylist(
      type: dataType,
      userId: userId,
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

  void _setList(List<PlayListModel>? list) {
    videoList.clear();
    _addList(list);
  }

  void _addList(List<PlayListModel>? list) {
    if (null != list && list.isNotEmpty) {
      videoList.addAll(list);
      update([dataType]);
    }
  }
}
