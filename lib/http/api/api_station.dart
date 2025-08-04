part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiStation on _Api {
  /// 频道-换一换
  Future<List<VideoBaseModel>?> fetchVideosChangeByStationId({
    required int stationId,
    required int page,
    required int pageSize,
  }) =>
      _fetchVideosByStationId(
        stationId: stationId,
        page: page,
        pageSize: pageSize,
      );

  /// 频道-更多
  Future<List<VideoBaseModel>?> fetchVideosMoreByStationId({
    required int stationId,
    VideoSortType? sortType,
    required int page,
    required int pageSize,
  }) =>
      _fetchVideosByStationId(
        stationId: stationId,
        sortType: sortType,
        page: page,
        pageSize: pageSize,
      );

  /// 频道-获取视频
  Future<List<VideoBaseModel>?> _fetchVideosByStationId({
    required int stationId,
    VideoSortType? sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: '/video/queryVideoMore',
        queryMap: {
          'stationId': stationId,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
