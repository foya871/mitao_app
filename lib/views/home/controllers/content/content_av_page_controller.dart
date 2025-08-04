import 'package:mitao_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:tuple/tuple.dart';

import '../../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/content_model.dart';
import 'package:get/get.dart';

const _pageSize = 20;
const _useObs = true;
const _orderTypeMostVideos = 1;
const _orderTypeMostFans = 2;
const _orderTypeNameFilter = 3;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<ContentHotModel> {
  final BaseRefreshTabIndexKey tabKey;
  final String Function()? firstSpellGetter;
  _DataKeeper({required this.tabKey, this.firstSpellGetter});

  @override
  bool get useObs => _useObs;

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  Future<List<ContentHotModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final orderType = ContentAvPageController.getOrderType(tabKey.index);
    return Api.fetchContentActressAvMore(
      page: page,
      pageSize: _pageSize,
      orderType: orderType,
      firstSpell: firstSpellGetter?.call(),
    );
  }
}

class ContentAvPageController extends BaseRefreshTabController {
  static const sortTypeTabs = [
    Tuple2('最多片量', _orderTypeMostVideos),
    Tuple2('最多粉丝', _orderTypeMostFans),
    Tuple2('姓名筛选', _orderTypeNameFilter),
  ];
  static const mostVideosIndex = 0;
  static const mostFansIndex = 1;
  static const nameFilterIndex = 2;
  static const defaultIndex = mostFansIndex;
  static int getOrderType(int index) => sortTypeTabs[index].item2;

  final selectedName = 'A'.obs;

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    String Function()? firstSpellGetter;
    if (key.index == nameFilterIndex) {
      firstSpellGetter = () => selectedName.value;
    }
    return _DataKeeper(tabKey: key, firstSpellGetter: firstSpellGetter);
  }

  void onTapName(String name) {
    selectedName.value = name;
    final future = onRefresh(BaseRefreshTabIndexKey(nameFilterIndex));
    FutureLoadingDialog(future).show();
  }
}
