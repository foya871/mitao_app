/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-08 21:30:21
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-24 16:42:32
 * @FilePath: /mitao_app/lib/src/views/search/coms/hot_video.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/components/short_widget/video_base_cell.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/video_base_model.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class HotVideo extends StatefulWidget {
  final int searchType;
  final int loadType;
  const HotVideo({super.key, required this.loadType, required this.searchType});

  @override
  State<HotVideo> createState() => _HotVideo();
}

class _HotVideo extends State<HotVideo> {
  final _pageSize = 20;
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<VideoBaseModel>(
        url: '/search/popular',
        queryMap: {
          'pageSize': _pageSize,
          'loadType': widget.loadType,
          'page': pageKey,
          'searchType': widget.searchType
        },
        complete: VideoBaseModel.fromJson);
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
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {
            return VideoBaseCell.small(video: value);
          }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 14.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 182 / 146),
        ),
      ),
    );
  }
}
