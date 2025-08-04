part of 'api.dart';

extension ApiBlogger on _Api {
  Future<List<BloggerModel>?> fetchBloggerList({
    required bool hot,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BloggerModel>(
        url: 'blogger/getBloggerList',
        queryMap: {
          'hot': hot,
          'page': page,
          'pageSize': pageSize,
        },
        complete: BloggerModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
