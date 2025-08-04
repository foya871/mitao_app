/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-23 17:11:21
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-23 17:44:52
 * @FilePath: /mitao_app/lib/src/views/search/result/search_short_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/components/back_to_top/floating_back_to_top_scaffold.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/search/search_res_model.dart';
import 'package:mitao_app/model/video_base_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/views/short_video_player/short_video_list/short_video_list_cell.dart';

class SearchShortResult extends StatefulWidget {
  final int searchType;
  const SearchShortResult({super.key, required this.searchType});

  @override
  State<SearchShortResult> createState() => _SearchShortResult();
}

class _SearchShortResult extends State<SearchShortResult> {
  final _pageSize = 20;
  final _scrollController = ScrollController();
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();
  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);
    final isLastPage = videos.videoList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos.videoList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos.videoList, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    ever(searchvc.keyWord, (v) {
      _pagingController.refresh();
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: FloatingBackToTopScaffold(
        scrollController: _scrollController,
        body: RefreshIndicator(
            onRefresh: () => Future.sync(
                  () => _pagingController.refresh(),
                ),
            child: PagedMasonryGridView.count(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                mainAxisSpacing: 8.w,
                crossAxisSpacing: 4.w,
                scrollController: _scrollController,
                pagingController: _pagingController,
                physics: const AlwaysScrollableScrollPhysics(),
                builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
                    noMoreItemsIndicatorBuilder: (_) {
                  return const NoMore();
                }, noItemsFoundIndicatorBuilder: (_) {
                  return const NoData();
                }, itemBuilder: (context, value, index) {
                  final v = value;
                  final h =
                      v.height! == 0 ? 273.w : v.height! / v.width! * 173.w;
                  return ShortVideoListCell(
                    width: 183.w,
                    imageHeight: h,
                    model: v,
                  ).onTap(
                    () {
                      Get.toShortVideoPlay(
                        _pagingController.itemList!,
                        initVideoId: v.videoId,
                      );
                    },
                  );
                }),
                crossAxisCount: 2)),
      ),
    );
  }
}
