import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/station_model.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/utils.dart';
import 'package:get/get.dart';

const _useObs = true;

class StationDetailWithRankdingPageController
    extends BaseRefreshSimpleController<VideoBaseModelWithIndex> {
  StationModel station = StationModel.empty();

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModelWithIndex>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final resp = await Api.fetchVideosMoreByStationId(
      stationId: station.stationId,
      page: -1, // 不分页
      pageSize: -1, // 不分页
    );
    if (resp == null) return null;
    return VideoBaseModelWithIndex.fromList(resp);
  }

  @override
  bool noMoreChecker(List resp) => true;

  @override
  void onInit() {
    final s = Utils.asType<StationModel>(Get.arguments['station']);
    if (s != null) {
      station = s;
    }
    super.onInit();
  }
}
