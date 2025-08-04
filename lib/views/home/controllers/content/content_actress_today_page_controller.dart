import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/content_model.dart';

const _pageSize = 20;
const _useObs = true;

class ContentActressTodayPageController
    extends BaseRefreshSimpleController<dynamic> {
  late Future<List<ContentHotModel>?> hotFuture;

  bool _noMore = false;

  @override
  bool get useObs => _useObs;

  // 这里显示热门女优要放到最后，而且这里要分页，那么直接把热门女优也认为是一个fetch
  @override
  Future<List<dynamic>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final today =
        await Api.fetchContentUpdatedToday(page: page, pageSize: _pageSize);
    if (today == null) return null;

    if (today.length < _pageSize) {
      if (!_noMore) {
        _noMore = true;
        final t = <dynamic>[];
        t.addAll(today);
        // 本页不足了，那么直接在后面补一个热门
        final hotList = await hotFuture;
        t.add(hotList ?? []);
        return t;
      }
    }
    return today;
  }

  @override
  bool noMoreChecker(List resp) => _noMore;

  @override
  void onInit() {
    hotFuture = Api.fetchHotContentActressAv();
    super.onInit();
  }
}
