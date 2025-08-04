import '../../../../http/api/api.dart';
import '../../../../model/video_base_model.dart';
import 'home_tab_base_controller.dart';

const _pageSize = 20;
const _userObs = true;

class HomeTabVideosByLatestController
    extends HomeTabBaseController<VideoBaseModel> {
  HomeTabVideosByLatestController(super.classify);

  @override
  bool get useObs => _userObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByClassifyId(
      classifyId: classify.classifyId,
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
