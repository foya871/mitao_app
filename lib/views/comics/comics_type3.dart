/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 21:01:20
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-22 17:34:38
 * @FilePath: /mitao_app/lib/src/views/comics/comics_type2.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/components/comics/comics_cell.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_base.dart';
import 'package:mitao_app/model/comics/comics_tag.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/enum.dart';

class ComicsType3 extends StatefulWidget {
  const ComicsType3({
    super.key,
  });

  @override
  State<StatefulWidget> createState() => _ComicsType3();
}

class _ComicsType3 extends State<ComicsType3> {
  var active = 2;
  var tagIds = [0];
  var show = false;
  final List<ComicsTagModel> _tags = [
    ComicsTagModel.fromJson({
      "id": "63dcca76c74d6466ce230a07",
      "tagId": 0,
      "title": "全部",
      "sortNum": 1,
      "status": 0,
      "createdAt": "2023-02-03T08:48:54.547+0000",
      "updatedAt": "2023-02-03T08:48:54.547+0000"
    })
  ];

  final _pageSize = 15;
  final PagingController<int, ComicsBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  Future initdata() async {
    final tags = await httpInstance.get<ComicsTagModel>(
        url: '/comics/other/tagList', complete: ComicsTagModel.fromJson);
    if (tags != null) {
      setState(() {
        _tags.addAll(tags);
        show = true;
      });
    }
  }

  Future _initListData(int pageKey) async {
    final comics = await httpInstance.post<ComicsBaseModel>(
        url: '/comics/base/findList',
        body: {
          'pageSize': _pageSize,
          'orderType': active,
          'page': pageKey,
          'tagIds': tagIds.contains(0) ? null : tagIds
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
    initdata();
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
                      left: 14.w, right: 14.w, top: 5.w, bottom: 14.w),
                  child: const AdBanner(
                    adress: AdPlaceNameEnum.INDEXBANNER,
                  ),
                ),
              ),
              show
                  ? ComicsSort(
                      tags: _tags,
                      callback: (v) {
                        active = v;
                        _pagingController.refresh();
                      },
                      callbackTags: (v) {
                        tagIds = [v];
                        _pagingController.refresh();
                      },
                      height: 85.w,
                    )
                  : const SliverToBoxAdapter(),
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
              )
            ])));
  }
}

// ignore: must_be_immutable
class ComicsSort extends StatelessWidget {
  List<ComicsTagModel> tags;
  final double height;
  final Function callback;
  final Function callbackTags;
  ComicsSort(
      {super.key,
      required this.height,
      required this.callback,
      required this.callbackTags,
      required this.tags});

  @override
  Widget build(BuildContext context) {
    final sorts = [
      {
        'name': '人气',
        'type': 1,
        'ic1': 'assets/comics/ic_rq_n.png',
        'ic2': 'assets/comics/ic_rq_y.png'
      },
      {
        'name': '更新',
        'type': 2,
        'ic1': 'assets/comics/ic_gx_n.png',
        'ic2': 'assets/comics/ic_gx_y.png'
      },
      {
        'name': '完结',
        'type': 3,
        'ic1': 'assets/comics/ic_wj_n.png',
        'ic2': 'assets/comics/ic_wj_y.png'
      }
    ];
    ValueNotifier<int> idx = ValueNotifier(2);
    ValueNotifier<int> tagIds = ValueNotifier(0);

    return SliverAppBar(
      toolbarHeight: height,
      pinned: true,
      elevation: 0,
      leadingWidth: 0,
      backgroundColor: COLOR.hexColor('#ffffff'),
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      surfaceTintColor: COLOR.hexColor('#ffffff'),
      leading: const SizedBox.shrink(),
      flexibleSpace: Container(
        height: height,
        color: Colors.white,
        child: Column(
          children: [
            Container(
              height: 40.w,
              margin: EdgeInsets.only(bottom: 15.w),
              color: COLOR.hexColor('#f5f5f5'),
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: tags.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ValueListenableBuilder(
                        valueListenable: tagIds,
                        builder: (context, value, child) {
                          return GestureDetector(
                            onTap: () {
                              if (value == tags[index].tagId) return;
                              tagIds.value = tags[index].tagId!;
                              callbackTags(tagIds.value);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              margin: EdgeInsets.only(
                                  left: 14.w, top: 8.w, bottom: 8.w),
                              decoration: BoxDecoration(
                                color: value == tags[index].tagId
                                    ? Colors.white
                                    : COLOR.hexColor('#f5f5f5'),
                                border: Border.all(
                                    color: value == tags[index].tagId
                                        ? COLOR.hexColor('#DD001B')
                                        : COLOR.hexColor('#f5f5f5')),
                                borderRadius: BorderRadius.circular(12.w),
                              ),
                              child: Text(
                                '${tags[index].title}',
                                style: TextStyle(
                                    color: value == tags[index].tagId
                                        ? COLOR.hexColor('#DD001B')
                                        : COLOR.hexColor('#666666')),
                              ),
                            ),
                          );
                        });
                  }),
            ),
            ValueListenableBuilder(
                valueListenable: idx,
                builder: (context, value, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: sorts.map((v) {
                      return Padding(
                        padding: EdgeInsets.only(
                            right: 6.w, left: 14.w, bottom: 5.w),
                        child: GestureDetector(
                          onTap: () {
                            idx.value = v['type'] as int;
                            callback(v['type']);
                          },
                          child: Row(
                            children: [
                              Image.asset(
                                value == v['type']
                                    ? '${v['ic2']}'
                                    : '${v['ic1']}',
                                width: 17.w,
                                height: 17.w,
                              ),
                              Padding(padding: EdgeInsets.only(right: 5.w)),
                              Text(
                                '${v['name']}',
                                style: TextStyle(
                                    color: COLOR.hexColor('#666666'),
                                    fontSize: 12.w),
                              )
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  );
                })
          ],
        ),
      ),
    );
  }
}
