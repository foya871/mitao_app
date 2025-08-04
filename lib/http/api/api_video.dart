part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 查询刷片列表
  Future<List<VideoBaseModel>?> fetchBrushVideo({
    required int classifyId,
    required int page,
    required int pageSize,
    required int sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: '/video/queryBrushVideos',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          'classifyId': classifyId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询网黄
  Future<PornographyListResp?> fetchPornography({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: '/video/getPornographyList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: PornographyListResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 查询视频-喜好标签
  Future<List<VideoBaseModel>?> fetchVideosByTags({
    required int page,
    required int pageSize,
    required int sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: '/video/getVideosByTags',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 短视频-发现
  Future<List<VideoBaseModel>?> fetchShortVideoDiscover({
    required int page,
    required int pageSize,
    int? sortType,
    String? tagTitle,
  }) =>
      _fetchShortVideo(
        page: page,
        pageSize: pageSize,
        sortType: sortType,
        tagTitle: tagTitle,
      );

  // 短视频-推荐
  Future<List<VideoBaseModel>?> fetchShortVideoRecommend({
    required int page,
    required int pageSize,
  }) =>
      _fetchShortVideo(page: page, pageSize: pageSize, recommend: true);

  // 短视频
  Future<List<VideoBaseModel>?> _fetchShortVideo({
    required int page,
    required int pageSize,
    bool? recommend,
    int? sortType,
    String? tagTitle,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryShortVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'recommend': recommend,
          'sortType': sortType,
          'tagTitle': tagTitle,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
