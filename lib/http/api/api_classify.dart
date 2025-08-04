/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2024-09-25 09:47:19
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/http/api/api_classify.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiClassify on _Api {
  /// classify的列表
  Future<List<ClassifyModel>?> fetchHomeClasifyList() =>
      _fetchClassifyList(ClassifyMarkEnum.home);
  Future<List<ClassifyModel>?> fetchAnimeClasifyList() =>
      _fetchClassifyList(ClassifyMarkEnum.anime);
  Future<List<ClassifyModel>?> _fetchClassifyList(ClassifyMark mark) async {
    try {
      final resp = await httpInstance.get<ClassifyModel>(
        url: '/video/classifyList',
        queryMap: {'mark': mark},
        complete: ClassifyModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取classify下的频道
  Future<List<StationModel>?> fetchStationsByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<StationModel>(
        url: '/video/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: StationModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取classify下的视频
  Future<List<VideoBaseModel>?> fetchVideosByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
    VideoSortType? sortType,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: '/video/getByClassifyId',
        queryMap: {
          'classifyId': classifyId,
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

  Future<List<BloggerVideoCollectionModel>?>
      fetchBloggerVideoCollectionByClassifyId(int classifyId) async {
    try {
      final resp = await httpInstance.get<BloggerVideoCollectionModel>(
        url: '/bloggerCollection/queryCollectionByUser',
        queryMap: {
          'classifyId': classifyId,
        },
        complete: BloggerVideoCollectionModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
