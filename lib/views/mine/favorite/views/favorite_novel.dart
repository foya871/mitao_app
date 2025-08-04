/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-16 21:23:45
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-16 21:39:09
 * @FilePath: /mitao_app/lib/src/views/mine/favorite/views/favorite_novel.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:get/get.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';

import 'package:mitao_app/http/service/api_service.dart';

import 'package:mitao_app/model/novel/novel_model.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/novel/common/view/novel_item_view.dart';

class FavoriteNovel extends StatefulWidget {
  const FavoriteNovel({super.key});

  @override
  State<FavoriteNovel> createState() => _FavoriteNovel();
}

class _FavoriteNovel extends State<FavoriteNovel> {
  final _pageSize = 15;
  final PagingController<int, NovelModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final comics = await httpInstance.get<NovelModel>(
        url: 'fiction/like/list',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: NovelModel.fromJson);

    final isLastPage = comics.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(comics);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(comics, nextPageKey as int?);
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
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<NovelModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {
            return SizedBox(
              child: NovelItemView(
                novelName: value.fictionTitle,
                coverImage: value.coverImg,
              ),
            ).onOpaqueTap(() {
              Get.toNamed(
                Routes.novel_details,
                arguments: {
                  "fictionId": value.fictionId,
                },
                preventDuplicates: false,
              );
            });
          }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 12.w,
              crossAxisSpacing: 6.w,
              crossAxisCount: 3,
              childAspectRatio: 119.w / 187.h),
        ),
      ),
    );
  }
}
