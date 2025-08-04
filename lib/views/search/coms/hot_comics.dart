/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-24 16:43:11
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-24 16:45:59
 * @FilePath: /mitao_app/lib/src/views/search/coms/hot_comics.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:mitao_app/components/comics/comics_cell.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';

import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_base.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class HotComics extends StatefulWidget {
  final int loadType;
  const HotComics({super.key, required this.loadType});

  @override
  State<HotComics> createState() => _HotVideo();
}

class _HotVideo extends State<HotComics> {
  final _pageSize = 15;
  final PagingController<int, ComicsBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<ComicsBaseModel>(
        url: '/hot/search/popularComic',
        queryMap: {
          'pageSize': _pageSize,
          'loadType': widget.loadType,
          'page': pageKey,
        },
        complete: ComicsBaseModel.fromJson);
    final isLastPage = videos.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedGridView(
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          pagingController: _pagingController,
          padding: EdgeInsets.all(4.w),
          builderDelegate: PagedChildBuilderDelegate<ComicsBaseModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {
            return ComicsCell(
              comics: value,
            );
          }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 12.w,
              crossAxisSpacing: 6.w,
              crossAxisCount: 3,
              childAspectRatio: 119 / 188),
        ),
      ),
    );
  }
}
