/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-17 20:57:55
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-17 21:46:50
 * @FilePath: /mitao_app/lib/src/views/mine/profit/buy_details.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/mine/buy_dynamic.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';

class BuyDetails extends StatefulWidget {
  final int dynamicId;
  const BuyDetails({super.key, required this.dynamicId});

  @override
  State<StatefulWidget> createState() => _BuyDetails();
}

class _BuyDetails extends State<BuyDetails> {
  final _pageSize = 20;
  final PagingController<int, BuyDynamic> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final buys = await httpInstance.get<BuyDynamic>(
        url: 'community/dynamic/user/purDetails',
        queryMap: {
          'pageSize': _pageSize,
          'dynamicId': widget.dynamicId,
          'page': pageKey,
        },
        complete: BuyDynamic.fromJson);
    final isLastPage = buys.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(buys);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(buys, nextPageKey as int?);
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('购买详情'),
        bottom: PreferredSize(
            preferredSize: Size.fromHeight(1.w),
            child: Container(
              height: 1.w,
              color: COLOR.hexColor('#F0F0F0'),
            )),
      ),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: PagedListView<int, BuyDynamic>(
            pagingController: _pagingController,
            padding: EdgeInsets.only(top: 20.w),
            builderDelegate: PagedChildBuilderDelegate<BuyDynamic>(
              noMoreItemsIndicatorBuilder: (_) {
                return const NoMore();
              },
              noItemsFoundIndicatorBuilder: (_) {
                return const NoData();
              },
              itemBuilder: (context, item, index) => Container(
                margin: EdgeInsets.only(
                    top: 10.w, left: 14.w, right: 14.w, bottom: 10.w),
                child: Container(
                  width: 368.w,
                  height: 66.w,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(bottom: 10.w),
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                      color: COLOR.hexColor('#F5F5F5'),
                      borderRadius: BorderRadius.circular(6.w)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${item.nickName}',
                            style: TextStyle(
                                color: COLOR.hexColor('#333333'),
                                fontSize: 14.w),
                          ),
                          Text(
                            '2021.07.28  24:05:35',
                            style: TextStyle(
                                color: COLOR.hexColor('#A4A4B2'),
                                fontSize: 12.w),
                          )
                        ],
                      ).padding(EdgeInsets.only(left: 12.w)),
                      Padding(
                        padding: EdgeInsets.only(right: 16.w),
                        child: Text(
                          '+${item.amount}',
                          style: TextStyle(
                              color: COLOR.hexColor('#DD001B'), fontSize: 20.w),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
