/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-09 19:02:02
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-09 19:07:36
 * @FilePath: /mitao_app/lib/src/views/comics/station_list.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/comics/comics_cell.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_base.dart';

class StationList extends StatefulWidget {
  final int stationId;
  final int orderType;
  const StationList(
      {super.key, required this.stationId, required this.orderType});

  @override
  State<StatefulWidget> createState() => _StationList();
}

class _StationList extends State<StationList> {
  final _pageSize = 15;
  final PagingController<int, ComicsBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final comics = await httpInstance.get<ComicsBaseModel>(
        url: '/comics/station/getStationComicsMore',
        queryMap: {
          'pageSize': _pageSize,
          'orderType': widget.orderType,
          'page': pageKey,
          'stationId': widget.stationId
        },
        complete: ComicsBaseModel.fromJson);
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
          pagingController: _pagingController,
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
      // ])
    );
  }
}
