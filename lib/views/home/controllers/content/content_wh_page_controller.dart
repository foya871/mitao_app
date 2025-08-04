import 'package:tuple/tuple.dart';

import '../../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/content_model.dart';

const _pageSize = 20;
const _useObs = true;
const _orderTypeMostVideos = 1;
const _orderTypeMostFans = 2;
const _orderTypeMostPlayed = 3;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<ContentHotModel> {
  final BaseRefreshTabIndexKey tabKey;
  _DataKeeper({required this.tabKey});

  @override
  bool get useObs => _useObs;

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  Future<List<ContentHotModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final orderType = ContentWhPageController.getOrderType(tabKey.index);
    return Api.fetchContentActressWhMore(
      page: page,
      pageSize: _pageSize,
      orderType: orderType,
    );
  }
}

class ContentWhPageController extends BaseRefreshTabController {
  static const sortTypeTabs = [
    Tuple2('最多片量', _orderTypeMostVideos),
    Tuple2('最多粉丝', _orderTypeMostFans),
    Tuple2('最多观看', _orderTypeMostPlayed),
  ];
  static const mostVideosIndex = 0;
  static const mostFansIndex = 1;
  static const mostPlayedIndex = 2;
  static const defaultIndex = mostFansIndex;
  static int getOrderType(int index) => sortTypeTabs[index].item2;

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    return _DataKeeper(
      tabKey: tabKey as BaseRefreshTabIndexKey,
    );
  }
}
