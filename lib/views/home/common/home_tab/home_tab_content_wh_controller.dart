import '../../../../http/api/api.dart';
import '../../../../model/content_model.dart';
import '../../../../utils/consts.dart';
import 'home_tab_base_controller.dart';

const _useObs = true;
const _pageSize = 20;

class HomeTabContentWhController
    extends HomeTabBaseController<ContentBaseModel> {
  HomeTabContentWhController(super.classify);
  @override
  bool get useObs => _useObs;

  List<ContentPortraitModel> contentPortraitList = <ContentPortraitModel>[];

  @override
  Future<List<ContentBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final resp = await Api.fetchPornography(page: page, pageSize: _pageSize);
    if (resp == null) return null;
    if (page == Consts.pageFirst && resp.contentList.isNotEmpty) {
      contentPortraitList = resp.contentList;
    }
    return resp.contentVideoList;
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
