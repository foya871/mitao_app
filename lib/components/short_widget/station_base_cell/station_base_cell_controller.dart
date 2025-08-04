import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../model/station_model.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/enum.dart';
import '../../base_refresh/base_data_keeper.dart';
import '../../base_refresh/base_refresh_page_counter.dart';

class StationBaseCellController extends GetxController
    with BaseRefreshPageCounter, BaseDataKeeper<VideoBaseModelWithIndex> {
  final StationModel station;
  bool _noMore = false;
  int _indexOffset = 0;

  StationBaseCellController(this.station);

  bool get defaultBodyNoPadding {
    if (station.isContentAvPortrait || station.isContentWhPortrait) return true;
    if (station.type == StationTypeEnum.episodeVideo ||
        station.type == StationTypeEnum.videoCollection) return true;
    if (station.isDouYinVertical) return true;
    return false;
  }

  @override
  void onInit() {
    data.addAll(VideoBaseModelWithIndex.fromList(
      station.videoList,
      offset: _indexOffset,
    ));
    _indexOffset = station.videoList.length;
    resetPage(page + 1); // 第2页开始
    super.onInit();
  }

  // 换一换
  void onTapChange() async {
    if (_noMore) return;
    List<VideoBaseModel>? resp;
    if (station.isInterestTag) {
      resp = await Api.fetchVideosByTags(
        page: page,
        pageSize: station.pageSize,
        sortType: VideoSortTypeEnum.latest,
      );
    } else {
      resp = await Api.fetchVideosChangeByStationId(
        stationId: station.stationId,
        page: page,
        pageSize: station.pageSize,
      );
    }

    if (resp == null) return;

    if (resp.isEmpty) {
      // 最后一页没数据，不刷新
      _noMore = true;
      return;
    }
    setData(VideoBaseModelWithIndex.fromList(resp, offset: _indexOffset));
    _indexOffset += resp.length;

    incPage();

    update();
  }

  // 更多影片
  void onTapMore() => Get.toStationDetail(station);
}
