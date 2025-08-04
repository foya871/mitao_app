part of 'api.dart';

///小说
extension ApiNovel on _Api {
  /// 获取分类
  Future<List<NovelClassifyModel>?> getNovelClassifts() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/other/classList',
        complete: NovelClassifyModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      throw e;
    }
  }

  /// 获取TAG
  Future<List<NovelTagModel>?> getNoveltags() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/other/tagList',
        complete: NovelTagModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      throw e;
    }
  }

  /// 获取小说列表
  Future<List<NovelModel>?> getNovelList({
    int? classId,
    int? fictionSpace,
    int? orderType,
    List<int>? tagIds,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'fiction/base/findList',
        body: {
          'classId': classId,
          'fictionSpace': fictionSpace,
          'orderType': orderType,
          'tagIds': tagIds,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      throw e;
    }
  }

  /// 获取TAG
  Future<List<NovelHotTagModel>?> getNovelHotTag() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/other/hotWordList',
        complete: NovelHotTagModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      throw e;
    }
  }

  /// 获取小说排行榜(周/月/上月)
  Future<List<NovelModel>?> getNovelRankingsList({
    required int rankType,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'fiction/base/rankList',
        body: {
          'rankType': rankType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      throw e;
    }
  }

  /// 根据热词标签搜索
  Future<List<NovelModel>?> searchNovelsByHotWordTags({
    required int tagId,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/findListByTag',
        queryMap: {
          'tagId': tagId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      throw e;
    }
  }

  /// 根据关键词搜索
  Future<List<NovelModel>?> searchNovelsByKeyWord({
    required String searchWord,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'searchWord': searchWord,
          'searchType': 5,
          'page': page,
          'pageSize': pageSize,
        },
        complete: SearchResModel.fromJson,
      );
      return response.factionList;
    } catch (e) {
      throw e;
    }
  }

  /// 小说详情
  Future<NovelDetailsModel?> getNovelDetails({
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/info',
        queryMap: {
          'fictionId': fictionId,
        },
        complete: NovelDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      throw e;
    }
  }

  /// 小说章节详情
  Future<NovelChaptersDetailsModel?> getNovelChapterDetails({
    required int fictionId,
    int? chapterId,
    int? chapterNum,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/chapterInfo',
        queryMap: {
          'fictionId': fictionId,
          'chapterId': chapterId,
          'chapterNum': chapterNum,
        },
        complete: NovelChaptersDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      throw e;
    }
  }

  /// 根据小说获取推荐小说列表
  Future<List<NovelModel>?> getNovelRecommendations({
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/getRec',
        queryMap: {
          'fictionId': fictionId,
        },
        complete: NovelModel.fromJson,
      );
      return response;
    } catch (e) {
      throw e;
    }
  }

  /// 收藏/取消收藏 小说
  Future<void> novelFavoriteOrCancel({
    required List<int> fictionId,
    required bool isLike,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'fiction/like/submit',
        body: {
          'fictionIds': fictionId,
          'isLike': isLike,
        },
      );
      return response;
    } catch (e) {
      throw e;
    }
  }

  ///  购买小说
  Future<void> novelBuy({
    required int chapterId,
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'fiction/buy/submit',
        body: {"chapterId": chapterId, "fictionId": fictionId},
      );
      return response;
    } catch (e) {
      throw e;
    }
  }
}
