import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/video_base_model.dart';

class BloggerVideoListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final int dataType;
  final int userId;

  BloggerVideoListPageController({
    required this.dataType,
    required this.userId,
  });

  final _pageSize = 10;
  List<VideoBaseModel> videoList = List<VideoBaseModel>.of([]);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    List<VideoBaseModel>? resp;
    if (dataType == 1) {
      resp = await Api.queryPersonVideoByType(
        userId: userId,
        videoMark: 1,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 2) {
      resp = await Api.queryPersonVideoByType(
        userId: userId,
        videoMark: 2,
        page: page,
        pageSize: _pageSize,
      );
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
    List<VideoBaseModel>? resp;
    if (dataType == 1) {
      resp = await Api.queryPersonVideoByType(
        userId: userId,
        videoMark: 1,
        page: page,
        pageSize: _pageSize,
      );
    } else if (dataType == 2) {
      resp = await Api.queryPersonVideoByType(
        userId: userId,
        videoMark: 2,
        page: page,
        pageSize: _pageSize,
      );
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

  void _setList(List<VideoBaseModel>? list) {
    videoList.clear();
    _addList(list);
  }

  void _addList(List<VideoBaseModel>? list) {
    if (null != list && list.isNotEmpty) {
      videoList.addAll(list);
      update([dataType]);
    }
  }
}
