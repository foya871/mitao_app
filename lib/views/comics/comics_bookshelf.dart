/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-25 19:20:25
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-12 09:27:19
 * @FilePath: /mitao_app/lib/src/views/comics/comics_bookshelf.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/common_permission_alert.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/http/service/api_service.dart';

import 'package:mitao_app/model/comics/comics_book.dart';
import 'package:mitao_app/model/comics/comics_details.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/comics/comics_chapter.dart';
import 'package:mitao_app/views/comics/comics_details.dart';

class ComicsBookshelf extends StatefulWidget {
  const ComicsBookshelf({super.key});

  @override
  State<StatefulWidget> createState() => _ComicsBookshelf();
}

class _ComicsBookshelf extends State<ComicsBookshelf> {
  final _pageSize = 15;
  ValueNotifier<bool> isEdit = ValueNotifier(false);
  ValueNotifier<bool> isAll = ValueNotifier(false);
  ValueNotifier<List<int>> select = ValueNotifier([]);
  final PagingController<int, ComicsBookModel> _pagingController =
      PagingController(firstPageKey: 1);
  var isVip = Get.find<UserService>().isVIP;
  Future _initListData(int pageKey) async {
    final comics = await httpInstance.get<ComicsBookModel>(
        url: '/comics/book/list',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: ComicsBookModel.fromJson);

    final isLastPage = comics.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(comics);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(comics, nextPageKey as int?);
    }
    isEdit.value = false;
  }

  Future bookDelete() async {
    await httpInstance.post(url: '/comics/book/submit/all', body: {
      'comicsIds': select.value,
    });
    isEdit.value = false;
    _pagingController.refresh();
  }

  void vipTip() {
    permission_alert(context, desc: "您还不是会员,会员才可以观看", oktitle: "立即开通",
        okAction: () {
      Get.toNamed(Routes.vip);
    });
  }

  Future initdata(int comicsId, int lastReadChapterId) async {
    if (lastReadChapterId == 0) {
      Navigator.push(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(
              builder: (context) => ComicsDetails(
                    comicsId: comicsId,
                  )));
      return;
    }
    // if (!isVip) {
    //   vipTip();
    //   return;
    // }
    final details = await httpInstance.get<ComicsDetailsModel>(
        url: '/comics/base/info',
        queryMap: {'comicsId': comicsId},
        complete: ComicsDetailsModel.fromJson);
    if (details != null) {
      Navigator.push(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(
              builder: (context) => ComicsChapter(
                    chapterId: lastReadChapterId,
                    chapters: details.chapterList!,
                    comicsInfo: details,
                  )));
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
          title: const Text('书架'),
          actions: [
            GestureDetector(
              onTap: () {
                if (isEdit.value) {
                  select.value = [];
                  isAll.value = false;
                }
                isEdit.value = !isEdit.value;
              },
              child: ValueListenableBuilder(
                  valueListenable: isEdit,
                  builder: (context, value, child) {
                    return Text(
                      value ? '取消' : '编辑',
                      style: TextStyle(
                          fontSize: 14.w, color: COLOR.hexColor('#666666')),
                    );
                  }),
            ),
            Padding(padding: EdgeInsets.only(right: 18.w))
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.5),
            child: Container(
              height: 1.w,
              color: COLOR.hexColor('F0f0f0'),
            ),
          ),
        ),
        body: KeepAliveWrapper(
          child: RefreshIndicator(
            onRefresh: () => Future.sync(
              () => _pagingController.refresh(),
            ),
            child: Flex(
              direction: Axis.vertical,
              children: [
                Expanded(
                    child: PagedListView<int, ComicsBookModel>(
                  pagingController: _pagingController,
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 20.w),
                  builderDelegate: PagedChildBuilderDelegate<ComicsBookModel>(
                    noMoreItemsIndicatorBuilder: (_) {
                      return const NoMore();
                    },
                    noItemsFoundIndicatorBuilder: (_) {
                      return const NoData();
                    },
                    itemBuilder: (context, item, index) => Container(
                        margin: EdgeInsets.only(top: 10.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ValueListenableBuilder(
                                valueListenable: isEdit,
                                builder: (context, value, child) {
                                  return value
                                      ? ValueListenableBuilder(
                                          valueListenable: select,
                                          builder: (context, vvv, child) {
                                            return Container(
                                              width: 16.w,
                                              height: 16.w,
                                              margin:
                                                  EdgeInsets.only(right: 6.w),
                                              child: Image.asset(
                                                vvv.contains(item.comicsId)
                                                    ? 'assets/comics/ic_edit_y.png'
                                                    : 'assets/comics/ic_edit.png',
                                                width: 16.w,
                                                height: 16.w,
                                              ),
                                            );
                                          })
                                      : const SizedBox.shrink();
                                }),
                            Container(
                              width: 80.w,
                              height: 102.w,
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6.w)),
                              child: ImageView(src: item.coverImg!),
                            ),
                            Padding(padding: EdgeInsets.only(left: 8.w)),
                            Expanded(
                                child: SizedBox(
                              height: 80.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${item.comicsTitle}',
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                    style: TextStyle(
                                        color: COLOR.hexColor('#333333'),
                                        fontSize: 12.w),
                                  ),
                                  Text(
                                      item.isEnd == true
                                          ? '已完结/共${item.chapterNewNum}话'
                                          : '更新至${item.chapterNewNum}话',
                                      style: TextStyle(
                                          color: COLOR.hexColor('#999999'),
                                          fontSize: 10.w))
                                ],
                              ),
                            )),
                            ValueListenableBuilder(
                                valueListenable: isEdit,
                                builder: (context, value, child) {
                                  return value
                                      ? const SizedBox.shrink()
                                      : ElevatedButton(
                                          onPressed: () {
                                            initdata(item.comicsId!,
                                                item.lastReadChapterId!);
                                          },
                                          style: ElevatedButton.styleFrom(
                                              minimumSize: Size(82.w, 25.w),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.w)),
                                              backgroundColor:
                                                  COLOR.hexColor('#F52443')),
                                          child: Text(
                                            item.lastReadChapterId != 0
                                                ? '续看'
                                                : '开始阅读',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.w),
                                          ));
                                })
                          ],
                        ).onOpaqueTap(() {
                          if (isEdit.value) {
                            if (select.value.contains(item.comicsId)) {
                              select.value.remove(item.comicsId);
                              select.value = [...select.value];
                            } else {
                              select.value.add(item.comicsId!);
                              select.value = [...select.value];
                            }
                          } else {
                            //去详情
                            initdata(item.comicsId!, item.lastReadChapterId!);
                          }
                        })),
                  ),
                )),
                ValueListenableBuilder(
                    valueListenable: isEdit,
                    builder: (context, value, child) {
                      return value
                          ? Container(
                              alignment: Alignment.topCenter,
                              height: 75.w,
                              width: 400.w,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                      top: BorderSide(
                                          color: COLOR.hexColor('f0f0f0')))),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  ValueListenableBuilder(
                                      valueListenable: isAll,
                                      builder: (context, value, child) {
                                        return TextButton(
                                            onPressed: () {
                                              if (value) {
                                                select.value = [];
                                              } else {
                                                select.value = [];
                                                for (var v in _pagingController
                                                    .itemList!) {
                                                  select.value.add(v.comicsId!);
                                                }
                                                select.value = [
                                                  ...select.value
                                                ];
                                              }
                                              isAll.value = !isAll.value;
                                            },
                                            child: Text(
                                              value ? '取消全选' : '全选',
                                              style: TextStyle(
                                                  color: COLOR.hexColor(value
                                                      ? '#000000'
                                                      : '#DC143C'),
                                                  fontSize: 16.w),
                                            ));
                                      }),
                                  Container(
                                    width: 1.w,
                                    height: 25.w,
                                    color: COLOR.hexColor('#F0F0F0'),
                                  ),
                                  ValueListenableBuilder(
                                      valueListenable: select,
                                      builder: (context, value, child) {
                                        return TextButton(
                                            onPressed: () {
                                              if (select.value.isEmpty) return;
                                              bookDelete();
                                            },
                                            child: Text(
                                              value.isNotEmpty
                                                  ? '删除(${value.length})'
                                                  : '删除',
                                              style: TextStyle(
                                                  color: COLOR.hexColor(
                                                      value.isNotEmpty
                                                          ? '#DC143C'
                                                          : '#000000'),
                                                  fontSize: 16.w),
                                            ));
                                      })
                                ],
                              ),
                            )
                          : const SizedBox.shrink();
                    })
              ],
            ),
          ),
        ));
  }
}
