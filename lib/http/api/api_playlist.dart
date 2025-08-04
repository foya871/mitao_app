part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiPlaylist on _Api {
  // 相关播单列表
  Future<List<VideoPlaylistModel>?> fetchPlaylistRecommend({
    required int videoId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'playlist/recommendList',
        queryMap: {
          'videoId': videoId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoPlaylistModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 播单视频列表
  Future<List<VideoBaseModel>?> fetchPlaylistVideos(
      {required int playlistId,
      required int page,
      required int pageSize,
      required int sortType}) async {
    try {
      final resp = await httpInstance.get(
        url: 'playlist/videoList',
        queryMap: {
          'playlistId': playlistId,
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

  // 查询播单列表
  Future<List<PlayListModel>?> fetchPlaylistByUser({
    required int userId,
    required int page,
    required int pageSize,
////类型：1-创建的播单 2-收藏的播单
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'playlist/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'type': type,
          'userId': userId,
        },
        complete: PlayListModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 播单点赞
  Future<bool> tooglePlaylistLike(
      {required int playlistId, required bool? like}) async {
    try {
      await httpInstance.post(
        url: 'playlist/like',
        body: {
          'playlistId': playlistId,
          'type': like == true ? 0 : 1,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 播单点赞
  Future<bool> tooglePlaylistFavorite(
      {required int playlistId, required bool? favorite}) async {
    try {
      await httpInstance.post(
        url: 'playlist/favorite',
        body: {
          'playlistId': playlistId,
          'type': favorite == true ? 0 : 1,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 播单详情
  Future<VideoPlaylistInfoModel?> fetchPlaylistInfo(int playlistId) async {
    try {
      final resp = await httpInstance.get(
        url: 'playlist/info',
        queryMap: {'playlistId': playlistId},
        complete: VideoPlaylistInfoModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
