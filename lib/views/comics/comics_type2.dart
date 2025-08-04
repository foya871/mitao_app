/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 21:01:20
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-25 14:31:09
 * @FilePath: /mitao_app/lib/src/views/comics/comics_type2.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/components/comics/comics_cell.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_base.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/enum.dart';

class ComicsType2 extends StatefulWidget {
  final int classId;
  const ComicsType2({super.key, required this.classId});

  @override
  State<StatefulWidget> createState() => _ComicsType2();
}

class _ComicsType2 extends State<ComicsType2> {
  var active = 2;

  final _pageSize = 15;
  final PagingController<int, ComicsBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final comics = await httpInstance.post<ComicsBaseModel>(
        url: '/comics/base/findList',
        body: {
          'pageSize': _pageSize,
          'orderType': active,
          'page': pageKey,
          'classId': widget.classId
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
            child: CustomScrollView(slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(
                      left: 14.w, right: 14.w, top: 5.w, bottom: 9.w),
                  child: const AdBanner(
                    adress: AdPlaceNameEnum.INDEXBANNER,
                  ),
                ),
              ),
              ComicsSort(
                callback: (v) {
                  active = v;
                  _pagingController.refresh();
                },
                height: 48.w,
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                sliver: PagedSliverGrid(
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
            ])));
  }
}

class ComicsSort extends StatelessWidget {
  final double height;

  final Function callback;
  const ComicsSort({super.key, required this.height, required this.callback});

  @override
  Widget build(BuildContext context) {
    final sorts = [
      {'name': '最新发布', 'type': 2},
      {'name': '最多观看', 'type': 1},
      {'name': '完结看到爽', 'type': 3}
    ];
    ValueNotifier<int> idx = ValueNotifier(2);
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      leadingWidth: 0,
      backgroundColor: COLOR.hexColor('#ffffff'),
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      surfaceTintColor: COLOR.hexColor('#ffffff'),
      leading: const SizedBox.shrink(),
      title: Container(
        height: height,
        alignment: Alignment.center,
        color: Colors.white,
        padding: EdgeInsets.only(bottom: 9.w),
        child: ValueListenableBuilder(
            valueListenable: idx,
            builder: (context, value, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: sorts.map((v) {
                  return GestureDetector(
                    onTap: () {
                      idx.value = v['type'] as int;
                      callback(v['type']);
                    },
                    child: Container(
                      width: 115.w,
                      alignment: Alignment.center,
                      height: 30.w,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.w),
                          color: COLOR.hexColor(
                              value == v['type'] ? '#F52443' : '#EFEFEF')),
                      child: Text(
                        '${v['name']}',
                        style: TextStyle(
                            color: COLOR.hexColor(
                                value == v['type'] ? '#ffffff' : '#666666'),
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  );
                }).toList(),
              );
            }),
      ),
    );
  }
}
