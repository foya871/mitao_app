import 'package:get/get.dart';
import 'package:tuple/tuple.dart';

import '../../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/station_model.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/utils.dart';

const _pageSize = 20;
bool _userObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final int? stationId;
  final StationType? stationType;
  final BaseRefreshTabIndexKey tabKey;
  _DataKeeper({
    required this.stationId,
    required this.stationType,
    required this.tabKey,
  });

  @override
  bool get useObs => _userObs;

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    if (stationId == null || stationType == null) return null;
    final sortType =
        StationDetailWithSortingPageController.getSortType(tabKey.index);
    if (StationTypeEnum.isInterestTag(stationType!)) {
      return Api.fetchVideosByTags(
        page: page,
        pageSize: _pageSize,
        sortType: sortType,
      );
    } else {
      return Api.fetchVideosMoreByStationId(
        stationId: stationId!,
        sortType: sortType,
        page: page,
        pageSize: _pageSize,
      );
    }
  }
}

class StationDetailWithSortingPageController
    extends BaseRefreshDefaultTabController {
  static const sortTypeTabs = [
    Tuple2('最近更新', VideoSortTypeEnum.latest),
    Tuple2('最多观看', VideoSortTypeEnum.mostPlayed),
    Tuple2('最多收藏', VideoSortTypeEnum.mostFav),
  ];
  static const mostPlayedIndex = 1;
  static const latestIndex = 0;
  static const mostFavIndex = 2;
  static const defaultIndex = latestIndex;
  static VideoSortType getSortType(int index) => sortTypeTabs[index].item2;

  StationModel station = StationModel.empty();

  final videoLayout = VideoLayout.big.obs; // 只对横版生效

  @override
  bool get useObs => _userObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    return _DataKeeper(
      stationId: station.isEmpty ? null : station.stationId,
      stationType: station.isEmpty ? null : station.type,
      tabKey: tabKey as BaseRefreshTabIndexKey,
    );
  }

  void onTapLayout() {
    if (videoLayout.value == VideoLayout.small) {
      videoLayout.value = VideoLayout.big;
    } else {
      videoLayout.value = VideoLayout.small;
    }
  }

  @override
  void onInit() {
    final s = Utils.asType<StationModel>(Get.arguments['station']);
    if (s != null) {
      station = s;
    }
    super.onInit();
  }
}
