/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-08 19:18:41
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-31 20:44:07
 * @FilePath: /mitao_app/lib/src/views/comics/comics_details.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/ad_banner/insert_ad.dart';
import 'package:mitao_app/components/base_page/base_loading_widget.dart';
import 'package:mitao_app/components/comics/comics_cell.dart';
import 'package:mitao_app/components/common_permission_alert.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_base.dart';
import 'package:mitao_app/model/comics/comics_chapter.dart';
import 'package:mitao_app/model/comics/comics_details.dart';
import 'package:mitao_app/routes/routes.dart';

import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:mitao_app/views/comics/comics_chapter.dart';

import '../../assets/styles.dart';

class ComicsDetails extends StatefulWidget {
  final int comicsId;
  const ComicsDetails({super.key, required this.comicsId});

  @override
  State<StatefulWidget> createState() => _ComicsDetails();
}

class _ComicsDetails extends State<ComicsDetails> {
  ComicsDetailsModel comicsInfo = ComicsDetailsModel.fromJson({});
  List<ComicsBaseModel> recComics = [];
  bool loading = true;
  double height = 0;
  ScrollController scrollController = ScrollController();
  ScrollController _scrollController = ScrollController();

  ValueNotifier<List<ComicsChapterModel>> chapterList = ValueNotifier([]);
  ValueNotifier<bool> sort = ValueNotifier(true);
  ValueNotifier<bool> offset = ValueNotifier(true);
  ValueNotifier<bool> isInBook = ValueNotifier(false);

  Future initdata() async {
    final details = await httpInstance.get<ComicsDetailsModel>(
        url: '/comics/base/info',
        queryMap: {'comicsId': widget.comicsId},
        complete: ComicsDetailsModel.fromJson);
    final recResp = await httpInstance.get<ComicsBaseModel>(
        url: '/comics/base/getRec',
        queryMap: {'comicsId': widget.comicsId},
        complete: ComicsBaseModel.fromJson);
    if (details != null) {
      comicsInfo = details;
      isInBook.value = details.isBooking;
      chapterList.value = comicsInfo.chapterList!;
      height = details.chapterList!.length * 72.w;
    }
    if (recResp != null) {
      recComics = recResp;
    }
    setState(() {
      loading = false;
    });
  }

  Future bookSubmit() async {
    await httpInstance.post(url: '/comics/book/submit', body: {
      'comicsId': widget.comicsId,
      'isInBook': isInBook.value ? false : true
    });
    comicsInfo.isBooking = !isInBook.value;
    isInBook.value = !isInBook.value;
  }

  void vipTip() {
    permission_alert(context, desc: "您还不是会员,会员才可以观看", oktitle: "立即开通",
        okAction: () {
      Get.toNamed(Routes.vip);
    });
  }

  ValueNotifier<bool> showTitle = ValueNotifier(false);
  void _onScroll() {
    if (_scrollController.offset >= 300.w) {
      showTitle.value = true;
    } else {
      showTitle.value = false;
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _onScroll();
    });
    initdata();
  }

  @override
  void dispose() {
    scrollController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void showComicsChapter() {
    scrollController.addListener(() {
      if (scrollController.offset < 100.w) {
        offset.value = true;
      }
      if (scrollController.offset > height - 600.w) {
        offset.value = false;
      }
    });
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: 800.w),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        builder: (BuildContext context) {
          return Stack(
            children: [
              SizedBox(
                width: 400.w,
                height: 700.w,
                child: Stack(
                  children: [
                    Flex(
                      direction: Axis.vertical,
                      children: [
                        SizedBox(
                          width: 400.w,
                          height: 57.w,
                          child: Stack(
                            children: [
                              Center(
                                child: Text(
                                  '全部章节',
                                  style: TextStyle(
                                      fontSize: 18.w,
                                      fontWeight: FontWeight.w600,
                                      color: COLOR.hexColor('#333333')),
                                ),
                              ),
                              Positioned(
                                  right: 18.w,
                                  top: 20.w,
                                  child: Image.asset(
                                    'assets/comics/ic_close.png',
                                    width: 14.w,
                                    height: 14.w,
                                  ).onTap(() {
                                    Navigator.pop(context);
                                  }))
                            ],
                          ),
                        ),
                        Container(
                          height: 29.w,
                          margin: EdgeInsets.only(bottom: 12.w),
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          color: COLOR.hexColor('#f1f1f1'),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                comicsInfo.isEnd == true
                                    ? '已完结/共${comicsInfo.chapterNewNum}话'
                                    : '连载中/更新至${comicsInfo.chapterNewNum}话',
                                style: TextStyle(
                                    color: COLOR.hexColor('#333333'),
                                    fontSize: 12.w),
                              ),
                              ValueListenableBuilder(
                                  valueListenable: sort,
                                  builder: (context, value, child) {
                                    return Row(
                                      children: [
                                        Text('正序',
                                                style: TextStyle(
                                                    color: COLOR.hexColor(value
                                                        ? '#DD001B'
                                                        : '#333333'),
                                                    fontSize: 12.w))
                                            .onTap(() {
                                          if (value) return;
                                          sort.value = !value;
                                          chapterList.value = [
                                            ...chapterList.value.reversed
                                          ];
                                        }),
                                        Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 11.w),
                                            child: const Text('|')),
                                        Text('反序',
                                                style: TextStyle(
                                                    color: COLOR.hexColor(!value
                                                        ? '#DD001B'
                                                        : '#333333'),
                                                    fontSize: 12.w))
                                            .onTap(() {
                                          if (!value) return;
                                          sort.value = !value;
                                          chapterList.value = [
                                            ...chapterList.value.reversed
                                          ];
                                        }),
                                      ],
                                    );
                                  })
                            ],
                          ),
                        ),
                        Expanded(
                            child: ValueListenableBuilder(
                                valueListenable: chapterList,
                                builder: (context, value, child) {
                                  return ListView.builder(
                                      padding: EdgeInsets.only(bottom: 34.w),
                                      controller: scrollController,
                                      itemCount: value.length,
                                      itemExtent: 72.w,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          margin: EdgeInsets.only(bottom: 10.w),
                                          height: 62.w,
                                          child: Row(
                                            children: [
                                              Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 14.w)),
                                              Stack(
                                                children: [
                                                  Container(
                                                    width: 111.w,
                                                    height: 62.w,
                                                    clipBehavior: Clip.hardEdge,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(6.w)),
                                                    child: ImageView(
                                                      src: value[index]
                                                              .coverImg ??
                                                          "",
                                                    ),
                                                  ),
                                                  comicsInfo.chapterList![index]
                                                              .watchCondition ==
                                                          2
                                                      ? Positioned(
                                                          right: 0.w,
                                                          top: 0,
                                                          child: Container(
                                                            width: 38.w,
                                                            height: 18.w,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius: Styles
                                                                  .borderRadius
                                                                  .mDiagonalRight,
                                                              color: Styles
                                                                  .color
                                                                  .primaryLight,
                                                            ),
                                                            child: Center(
                                                                child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Image.asset(
                                                                    Assets
                                                                        .iconGold,
                                                                    width: 13.w,
                                                                    height:
                                                                        13.w),
                                                                SizedBox(
                                                                    width: 3.w),
                                                                Text(
                                                                  '${comicsInfo.chapterList![index].price}',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize: Styles
                                                                        .fontSize
                                                                        .xs,
                                                                    color: Styles
                                                                        .color
                                                                        .whiteText,
                                                                  ),
                                                                )
                                                              ],
                                                            )),
                                                          ))
                                                      : const SizedBox.shrink()
                                                ],
                                              ),
                                              Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 6.w)),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    width: 260.w,
                                                    child: Row(
                                                      children: [
                                                        SizedBox(
                                                          width: 240.w,
                                                          child: Text(
                                                            '${value[index].chapterTitle}',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyle(
                                                                color: value[index]
                                                                            .chapterId ==
                                                                        comicsInfo
                                                                            .lastReadChapterId
                                                                    ? COLOR.hexColor(
                                                                        '#DD001B')
                                                                    : COLOR.hexColor(
                                                                        '#333333'),
                                                                fontSize: 12.w),
                                                          ),
                                                        ),
                                                        Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    right:
                                                                        4.w)),
                                                        value[index].chapterId ==
                                                                comicsInfo
                                                                    .lastReadChapterId
                                                            ? Image.asset(
                                                                'assets/comics/ic_position.png',
                                                                width: 10.w,
                                                              )
                                                            : const SizedBox
                                                                .shrink()
                                                      ],
                                                    ),
                                                  ),
                                                  Text(
                                                    Utils.dateFmt(
                                                        '${value[index].createdAt}'),
                                                    style: TextStyle(
                                                        color: COLOR.hexColor(
                                                          '#999999',
                                                        ),
                                                        fontSize: 10.w),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ).onOpaqueTap(() {
                                          Navigator.pop(context);

                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ComicsChapter(
                                                          chapterId:
                                                              value[index]
                                                                  .chapterId!,
                                                          chapters: comicsInfo
                                                              .chapterList!,
                                                          comicsInfo:
                                                              comicsInfo,
                                                          callBack: (v) {
                                                            isInBook.value = v;
                                                            comicsInfo
                                                                .isBooking = v;
                                                          })));
                                        });
                                      });
                                })),
                      ],
                    )
                  ],
                ),
              ),
              Positioned(
                  right: 25.w,
                  bottom: 152.w,
                  child: Image.asset(
                    'assets/comics/ic_active.png',
                    width: 36.w,
                    height: 36.w,
                  ).onTap(() {
                    if (comicsInfo.lastReadChapterId == 0) return;
                    var idx = chapterList.value.indexWhere(
                        (v) => v.chapterId == comicsInfo.lastReadChapterId);
                    var height = 72 * idx;
                    scrollController.jumpTo(height.w);
                  })),
              ValueListenableBuilder(
                  valueListenable: offset,
                  builder: (context, value, child) {
                    return Positioned(
                        right: 25.w,
                        bottom: 100.w,
                        child: Image.asset(
                          value
                              ? 'assets/comics/ic_bottom.png'
                              : 'assets/comics/ic_top.png',
                          width: 36.w,
                          height: 36.w,
                        ).onTap(() {
                          if (value) {
                            scrollController.jumpToBottomIfNecessary();
                          } else {
                            scrollController.jumpTo(0);
                          }
                        }));
                  })
            ],
          );
        });
  }

  List<Widget> buildTag() {
    if (comicsInfo.tagList == null) return [const SizedBox.shrink()];
    List<Widget> children = [];
    for (var i = 0; i < comicsInfo.tagList!.length; i++) {
      children.add(Container(
        color: COLOR.hexColor(i % 2 == 0 ? '#FFF6D9' : '#FFD9E2'),
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.1),
        child: Text(
          '${comicsInfo.tagList![i].title}',
          style: TextStyle(
              color: COLOR.hexColor(i % 2 == 0 ? '#FFA176' : '#FF7676')),
        ),
      ));
    }
    return children;
  }

  Widget buildHeader() {
    return Stack(
      children: [
        Container(
          width: 400.w,
          color: Colors.white,
          height: kIsWeb ? 304.w : 304.w + MediaQuery.of(context).padding.top.w,
          child: ImageView(src: comicsInfo.coverImg!),
        ),
        Positioned(
            bottom: 1.w,
            left: 0,
            child: Container(
              width: 400.w,
              height: 136.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AppImagePath.images_icons_ic_gradient),
                    fit: BoxFit.fill),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 14.w, top: 58.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${comicsInfo.comicsTitle}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.white, fontSize: 16.w),
                    ),
                    Padding(padding: EdgeInsets.only(top: 7.w)),
                    //标签
                    Wrap(
                      spacing: 12.w,
                      children: buildTag(),
                    )
                  ],
                ),
              ),
            )),
        Positioned(
            bottom: -2.w,
            left: 0,
            child: Container(
              width: 400.w,
              height: 21.w,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.w),
                      topRight: Radius.circular(14.w))),
            )),
      ],
    );
  }

  Widget buildDesc() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.symmetric(horizontal: 14.w),
      padding: EdgeInsets.only(bottom: 20.w, top: 2.w),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: COLOR.hexColor('#F0F0F0')))),
      child: Text(
        '${comicsInfo.info}',
        style: TextStyle(color: COLOR.hexColor('#333333'), fontSize: 11.w),
      ),
    );
  }

  Widget buildChapter() {
    if (comicsInfo.chapterList == null) return const SizedBox.shrink();
    return Column(
      children: [
        Padding(padding: EdgeInsets.only(top: 20.w)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: EdgeInsets.only(left: 14.w)),
            Expanded(
                child: Text(
              '章节',
              style: TextStyle(
                  color: COLOR.hexColor('#333333'),
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600),
            )),
            GestureDetector(
              onTap: () {
                showComicsChapter();
              },
              child: Row(
                children: [
                  Text(
                    comicsInfo.isEnd == true
                        ? '已完结'
                        : '更新至${comicsInfo.chapterNewNum}话',
                    style: TextStyle(
                        color: COLOR.hexColor('#999999'), fontSize: 12.w),
                  ),
                  Padding(padding: EdgeInsets.only(left: 8.w)),
                  Image.asset(
                    'assets/comics/ic_more.png',
                    width: 7.w,
                  )
                ],
              ),
            ),
            Padding(padding: EdgeInsets.only(right: 14.w))
          ],
        )
      ],
    );
  }

  Widget buildRecComics() {
    return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
        sliver: SliverGrid.builder(
            itemCount: recComics.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 5.w,
                mainAxisSpacing: 12.w,
                childAspectRatio: 119 / 188),
            itemBuilder: (BuildContext context, int index) {
              return ComicsCell(
                comics: recComics[index],
              );
            }));
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const BaseLoadingWidget();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
              child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                floating: false,
                snap: false,
                pinned: true,
                expandedHeight: 304.w,
                title: ValueListenableBuilder(
                    valueListenable: showTitle,
                    builder: (context, value, child) {
                      return value
                          ? Text('${comicsInfo.comicsTitle}')
                          : const SizedBox.shrink();
                    }),
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  collapseMode: CollapseMode.pin,
                  background: buildHeader(),
                ),
              ),
              SliverToBoxAdapter(
                child: buildDesc(),
              ),
              SliverToBoxAdapter(
                child: buildChapter(),
              ),
              SliverToBoxAdapter(
                child: Container(
                  height: 132.w,
                  margin: EdgeInsets.only(left: 14.w, top: 12.w),
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: comicsInfo.chapterList!.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 182.w,
                                  height: 104.w,
                                  margin: EdgeInsets.only(right: 8.w),
                                  alignment: Alignment.centerLeft,
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                      borderRadius: Styles.borderRadius.m),
                                  child: ImageView(
                                    src: comicsInfo
                                            .chapterList![index].coverImg ??
                                        '',
                                    height: 104.w,
                                    width: 182.w,
                                  ),
                                ),
                                comicsInfo.chapterList![index].watchCondition ==
                                        2
                                    ? Positioned(
                                        right: 8.w,
                                        top: 0,
                                        child: Container(
                                          width: 38.w,
                                          height: 18.w,
                                          decoration: BoxDecoration(
                                            borderRadius: Styles
                                                .borderRadius.mDiagonalRight,
                                            color: Styles.color.primaryLight,
                                          ),
                                          child: Center(
                                              child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(Assets.iconGold,
                                                  width: 13.w, height: 13.w),
                                              SizedBox(width: 3.w),
                                              Text(
                                                '${comicsInfo.chapterList![index].price}',
                                                style: TextStyle(
                                                  fontSize: Styles.fontSize.xs,
                                                  color: Styles.color.whiteText,
                                                ),
                                              )
                                            ],
                                          )),
                                        ))
                                    : const SizedBox.shrink()
                              ],
                            ),
                            Padding(padding: EdgeInsets.only(top: 8.w)),
                            SizedBox(
                              width: 182.w,
                              child: Text(
                                '${comicsInfo.chapterList![index].chapterTitle}',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: comicsInfo.lastReadChapterId ==
                                            comicsInfo
                                                .chapterList![index].chapterId
                                        ? COLOR.hexColor('#DD001B')
                                        : COLOR.hexColor('#333333'),
                                    fontSize: 12.w),
                              ),
                            )
                          ],
                        ).onOpaqueTap(() {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ComicsChapter(
                                      chapterId: comicsInfo
                                          .chapterList![index].chapterId!,
                                      chapters: comicsInfo.chapterList!,
                                      comicsInfo: comicsInfo,
                                      callBack: (v) {
                                        isInBook.value = v;
                                        comicsInfo.isBooking = v;
                                      })));
                        });
                      }),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  margin: EdgeInsets.only(left: 14.w, right: 14.w, top: 20.w),
                  child: InsertAd(
                    adress: AdPlaceNameEnum.COMMUNITY_COMICS,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(left: 14.w, top: 20.w),
                  child: Text(
                    '同类作品推荐',
                    style: TextStyle(
                        color: COLOR.hexColor('#333333'),
                        fontSize: 18.w,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              buildRecComics()
            ],
          )),
          Container(
            height: 87.w,
            width: 400.w,
            alignment: Alignment.center,
            padding: EdgeInsets.only(
                bottom: kIsWeb ? 34 : 0, right: 28.w, left: 28.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ValueListenableBuilder(
                    valueListenable: isInBook,
                    builder: (context, value, child) {
                      return Row(
                        children: [
                          Image.asset(
                            value
                                ? 'assets/comics/ic_wj_y.png'
                                : 'assets/comics/ic_join.png',
                            width: 20.w,
                            height: 20.w,
                          ),
                          Padding(padding: EdgeInsets.only(left: 5.w)),
                          Text(
                            value ? '移出书架' : '加入书架',
                            style: TextStyle(
                                color: COLOR.hexColor('#333333'),
                                fontSize: 16.w),
                          )
                        ],
                      ).onTap(() {
                        bookSubmit();
                      });
                    }),
                ElevatedButton(
                    onPressed: () {
                      if (comicsInfo.chapterList!.isEmpty) return;

                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ComicsChapter(
                                  chapterId: comicsInfo.lastReadChapterId == 0
                                      ? comicsInfo.chapterList![0].chapterId!
                                      : comicsInfo.lastReadChapterId!,
                                  chapters: comicsInfo.chapterList!,
                                  comicsInfo: comicsInfo,
                                  callBack: (v) {
                                    isInBook.value = v;
                                    comicsInfo.isBooking = v;
                                  })));
                    },
                    style: ElevatedButton.styleFrom(
                        minimumSize: Size(230.w, 42.w),
                        backgroundColor: COLOR.hexColor('#F52443')),
                    child: Text(
                      comicsInfo.lastReadChapterId != 0 ? '续看' : '开始阅读',
                      style: TextStyle(color: Colors.white, fontSize: 16.w),
                    )),
              ],
            ),
          )
        ],
      ),
    );
  }
}
