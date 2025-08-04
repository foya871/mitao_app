/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-10 18:57:03
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-02 19:06:07
 * @FilePath: /mitao_app/lib/src/views/comics/comics_chapter.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/assets/styles.dart';

import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/base_page/base_loading_widget.dart';
import 'package:mitao_app/components/common_permission_alert.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/http/service/api_code.dart';
import 'package:mitao_app/http/service/api_error_code_wrap.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_chapter.dart';
import 'package:mitao_app/model/comics/comics_details.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';

class ComicsChapter extends StatefulWidget {
  final List<ComicsChapterModel> chapters;
  final int chapterId;
  final ComicsDetailsModel comicsInfo;
  final Function? callBack;
  const ComicsChapter(
      {super.key,
      required this.chapterId,
      required this.chapters,
      required this.comicsInfo,
      this.callBack});

  @override
  State<StatefulWidget> createState() => _ComicsChapter();
}

class _ComicsChapter extends State<ComicsChapter> {
  ComicsChapterModel chapter = ComicsChapterModel.fromJson({});
  bool loading = true;
  int activeIdx = 0;

  double height = 0;
  ScrollController scrollController = ScrollController();
  final ScrollController _scrollController = ScrollController();
  ValueNotifier<List<ComicsChapterModel>> chapterList = ValueNotifier([]);
  ValueNotifier<bool> isInBook = ValueNotifier(false);
  ValueNotifier<bool> sort = ValueNotifier(true);
  ValueNotifier<bool> offset = ValueNotifier(true);
  double scrollTop = 0;
  ValueNotifier<bool> show = ValueNotifier(true);

  Future initdata() async {
    final details = await httpInstance.get<ComicsChapterModel>(
        url: '/comics/base/chapterInfo',
        queryMap: {'chapterId': widget.chapterId},
        complete: ComicsChapterModel.fromJson);
    if (details != null) {
      setState(() {
        chapter = details;
        loading = false;
      });
    }
  }

  @override
  void initState() {
    initdata();
    activeIdx =
        widget.chapters.indexWhere((v) => v.chapterId == widget.chapterId);
    chapterList.value = widget.chapters;
    height = widget.chapters.length * 72.w;
    isInBook.value = widget.comicsInfo.isBooking!;
    _scrollController.addListener(() {
      if (_scrollController.offset - scrollTop > 0) {
        if (show.value = false) return;
        show.value = false;
      }
      if (_scrollController.offset - scrollTop < 0) {
        if (show.value = true) return;
        show.value = true;
      }
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        show.value = true;
      }
      // Timer.periodic(const Duration(milliseconds: 500), (t) {
      scrollTop = _scrollController.offset;
      //   t.cancel();
      // });
    });
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future bookSubmit() async {
    await httpInstance.post(url: '/comics/book/submit', body: {
      'comicsId': widget.comicsInfo.comicsId,
      'isInBook': isInBook.value ? false : true
    });
    isInBook.value = !isInBook.value;
    if (widget.callBack != null) {
      widget.callBack!(isInBook.value);
    }
  }

  Future chapterBuy() async {
    try {
      await httpInstance.post(url: '/comics/base/tran/pur/comics', body: {
        'chapterId': widget.chapterId,
      });
      initdata();
      Get.find<UserService>().updateAPIAssetsInfo();
    } catch (e) {
      final code = ApiErrorWrap.wrap(e).code ?? 0;
      if (code == ApiCode.goldLack) {
        permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
            okAction: () {
          Get.toNamed(Routes.recharge);
        });
      }
    }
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
                                widget.comicsInfo.isEnd == true
                                    ? '已完结/共${widget.comicsInfo.chapterNewNum}话'
                                    : '连载中/更新至${widget.comicsInfo.chapterNewNum}话',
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
                                                          BorderRadius.circular(
                                                              6.w)),
                                                  child: ImageView(
                                                    src:
                                                        value[index].coverImg ??
                                                            "",
                                                  ),
                                                ),
                                                widget.chapters[index]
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
                                                            color: Styles.color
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
                                                                  height: 13.w),
                                                              SizedBox(
                                                                  width: 3.w),
                                                              Text(
                                                                '${widget.chapters[index].price}',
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
                                                padding:
                                                    EdgeInsets.only(left: 6.w)),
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
                                                      Container(
                                                        constraints:
                                                            BoxConstraints(
                                                                maxWidth:
                                                                    240.w),
                                                        child: Text(
                                                          '${value[index].chapterTitle}',
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                              color: value[index]
                                                                          .chapterId ==
                                                                      widget
                                                                          .chapterId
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
                                                                  right: 4.w)),
                                                      value[index].chapterId ==
                                                              widget.chapterId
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
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ComicsChapter(
                                                      chapterId: value[index]
                                                          .chapterId!,
                                                      chapters: widget
                                                          .comicsInfo
                                                          .chapterList!,
                                                      comicsInfo:
                                                          widget.comicsInfo
                                                            ..isBooking =
                                                                isInBook.value,
                                                      callBack: (v) {
                                                        widget.callBack!(v);
                                                      },
                                                    )));
                                      });
                                    });
                              }),
                        ),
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
                    if (widget.chapterId == 0) return;
                    var idx = chapterList.value
                        .indexWhere((v) => v.chapterId == widget.chapterId);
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

  @override
  Widget build(BuildContext context) {
    if (loading) return const BaseLoadingWidget();
    return Scaffold(
      body: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
              child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                title: Container(
                  alignment: Alignment.center,
                  width: 170.w,
                  child: Text(
                    '${widget.chapters[activeIdx].chapterTitle}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                floating: true,
                actions: [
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
                            ),
                            Padding(padding: EdgeInsets.only(right: 14.w))
                          ],
                        ).onTap(() {
                          bookSubmit();
                        });
                      }),
                ],
              ),
              chapter.canWatch == true
                  ? SliverList.builder(
                      itemBuilder: (context, index) {
                        return ImageView(
                          src: chapter.imgList![index],
                          minHeight: 200.w,
                        ).paddingTop(0);
                      },
                      itemCount: chapter.imgList!.length,
                    )
                  : Stack(
                      children: [
                        SizedBox(
                          width: 400.w,
                          child: Image.asset(
                            'assets/comics/de_bg.jpg',
                            width: 400.w,
                          ),
                        ),
                        Positioned.fill(
                            child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(color: Styles.color.transparent),
                        )),
                        chapter.reasonType == 3
                            ? Positioned.fill(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '您还不是全能会员哦，无法观看',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.w,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(
                                      '升级VIP畅看所有内容',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.w,
                                      ),
                                    ).padding(
                                        EdgeInsets.symmetric(vertical: 10.w)),
                                    Image.asset(
                                      'assets/comics/btn_vip.png',
                                      width: 164.w,
                                      height: 36.w,
                                    ).onOpaqueTap(() {
                                      Get.toNamed(Routes.vip);
                                    })
                                  ],
                                ),
                              )
                            : Positioned.fill(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '此章节需要金币购买才能观看',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.w,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Container(
                                      width: 164.w,
                                      alignment: Alignment.center,
                                      height: 36.w,
                                      margin: EdgeInsets.only(top: 10.w),
                                      decoration: const BoxDecoration(
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  'assets/novel/novel_gold_bg.png'))),
                                      child: Text(
                                        '支付${chapter.price}金币观看',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18.w,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ).onOpaqueTap(() {
                                      chapterBuy();
                                    })
                                  ],
                                ),
                              )
                      ],
                    ).sliver,
            ],
          )),
          ValueListenableBuilder(
              valueListenable: show,
              builder: (context, value, child) {
                return Offstage(
                    offstage: !value,
                    child: Container(
                      height: 84.w,
                      width: 400.w,
                      color: Colors.white,
                      margin: EdgeInsets.only(bottom: kIsWeb ? 34.w : 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                              onPressed: () {
                                //当前章节下标
                                if (activeIdx == 0) {
                                  EasyToast.show('当前为第一话');
                                  return;
                                }
                                Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ComicsChapter(
                                              chapterId: widget
                                                  .chapters[activeIdx - 1]
                                                  .chapterId!,
                                              chapters: widget.chapters,
                                              comicsInfo: widget.comicsInfo
                                                ..isBooking = isInBook.value,
                                              callBack: (v) {
                                                widget.callBack!(v);
                                              },
                                            )));
                              },
                              style: ElevatedButton.styleFrom(
                                  minimumSize: Size(100.w, 42.w),
                                  backgroundColor: COLOR.hexColor('#F52443')),
                              child: Text(
                                '上一话',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16.w),
                              )),
                          ElevatedButton(
                              onPressed: () {
                                showComicsChapter();
                              },
                              style: ElevatedButton.styleFrom(
                                  minimumSize: Size(100.w, 42.w),
                                  backgroundColor: COLOR.hexColor('#F52443')),
                              child: Text(
                                '目录',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16.w),
                              )),
                          ElevatedButton(
                              onPressed: () {
                                if (activeIdx == widget.chapters.length - 1) {
                                  EasyToast.show('当前为最后一话');
                                  return;
                                }
                                Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ComicsChapter(
                                              chapterId: widget
                                                  .chapters[activeIdx + 1]
                                                  .chapterId!,
                                              chapters: widget.chapters,
                                              comicsInfo: widget.comicsInfo
                                                ..isBooking = isInBook.value,
                                              callBack: (v) {
                                                widget.callBack!(v);
                                              },
                                            )));
                              },
                              style: ElevatedButton.styleFrom(
                                  minimumSize: Size(100.w, 42.w),
                                  backgroundColor: COLOR.hexColor('#F52443')),
                              child: Text(
                                '下一话',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16.w),
                              ))
                        ],
                      ),
                    ));
              })
        ],
      ),
    );
  }
}
