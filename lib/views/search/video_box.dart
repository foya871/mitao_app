/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-19 15:20:10
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-25 13:59:24
 * @FilePath: /mitao_app/lib/src/views/search/video_box.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/back_to_top/floating_back_to_top_scaffold.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/components/short_widget/video_base_cell.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/tag/classify_tags_model.dart';
import 'package:mitao_app/model/video_base_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';

import '../../assets/assets.dart';
import '../../utils/enum.dart';

class VideoBox extends StatefulWidget {
  const VideoBox({super.key});

  @override
  State<StatefulWidget> createState() => _VideoBox();
}

class _VideoBox extends State<VideoBox> {
  final sortMark = [
    {'type': 0, 'name': '综合排序'},
    {'type': 1, 'name': '播放最多'},
    {'type': 2, 'name': '收藏最多'},
    {'type': 3, 'name': '最新上架'},
  ];
  final videoTypes = [
    {'type': 0, 'name': '全部类型'},
    {'type': 2, 'name': '金币'},
    {'type': 1, 'name': 'VIP'},
  ];

  List<Tags> tags = [];
  var tag = Tags.fromJson({'tagsTitle': '全部标签', 'tagsId': 0});
  ValueNotifier<int> mark = ValueNotifier(0);
  ValueNotifier<int> videoType = ValueNotifier(0);
  ValueNotifier<String> tagsTitle = ValueNotifier('全部标签');
  var itemKeys = [];

  Future fetchAllTags() async {
    final r = await Api.fetchAllVideoTags(1);
    if (r != null) {
      setState(() {
        tags = [tag, ...r];
        itemKeys = List.generate(tags.length, (index) => GlobalKey());
      });
    }
  }

  var isListStyle = false;

  final _pageSize = 20;
  final _scrollController = ScrollController();
  final _horScrollCtr = ScrollController();
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<VideoBaseModel>(
        url: '/video/queryVideoHouse',
        queryMap: {
          'pageSize': _pageSize,
          'sortMark': mark.value > 0 ? mark.value : null,
          'videoType': videoType.value > 0 ? videoType.value : null,
          'tagsTitle': tagsTitle.value == '全部标签' ? null : tagsTitle.value,
          'page': pageKey,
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
  initState() {
    super.initState();
    fetchAllTags();
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pagingController.dispose();
    super.dispose();
  }

  // ignore: non_constant_identifier_names
  Widget InitButton(
      ValueListenable valueListenable, String name, type, int params) {
    return ValueListenableBuilder(
        valueListenable: valueListenable,
        builder: (context, value, child) {
          return Container(
            height: 23.w,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            margin: EdgeInsets.only(right: 4.w),
            decoration: BoxDecoration(
                color: value == type
                    ? COLOR.hexColor('#D8201D')
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(11.5.w)),
            child: Text(
              name,
              style: TextStyle(
                  fontSize: 12.w,
                  color:
                      value == type ? Colors.white : COLOR.hexColor('#666666')),
            ),
          ).onOpaqueTap(() {
            if (params == 1) {
              if (value == type) return;
              mark.value = type;
              _pagingController.refresh();
            }
            if (params == 2) {
              if (value == type) return;
              tagsTitle.value = type;
              _pagingController.refresh();
            }
            if (params == 3) {
              if (value == type) return;
              videoType.value = type;
              _pagingController.refresh();
            }
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          elevation: 0,
          title: const Text(
            '片库分类',
          ),
          toolbarHeight: 48.w,
          backgroundColor: COLOR.hexColor('#ffffff'),
          shadowColor: const Color.fromRGBO(0, 0, 0, 0),
          surfaceTintColor: COLOR.hexColor('#ffffff'),
          bottom: PreferredSize(
              preferredSize: Size.fromHeight(126.w),
              child: SizedBox(
                height: 125.w,
                child: Column(
                  children: [
                    Container(
                      height: 1.0,
                      color: COLOR.hexColor('#F0F0F0'),
                    ),
                    Column(
                      children: [
                        Row(
                          children: sortMark.map((v) {
                            return InitButton(
                                mark, v['name'] as String, v['type'] as int, 1);
                          }).toList(),
                        ).paddingTop(14.w),
                        Container(
                            height: 23.w,
                            margin: EdgeInsets.symmetric(vertical: 20.w),
                            child: Row(
                              children: [
                                Expanded(
                                  child: ListView.builder(
                                      itemCount: tags.length,
                                      controller: _horScrollCtr,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          key: itemKeys[index],
                                          child: InitButton(
                                              tagsTitle,
                                              tags[index].tagsTitle!,
                                              tags[index].tagsTitle!,
                                              2),
                                        );
                                      }),
                                ),
                                Image.asset(Assets.iconFilter,
                                        width: 42.w, height: 16.w)
                                    .onTap(() {
                                  showFilterSheet(context, (value) {
                                    tagsTitle.value = value;
                                    int index = tags.indexWhere(
                                        (e) => e.tagsTitle == tagsTitle.value);
                                    scrollToIndex(index);
                                    _pagingController.refresh();
                                  });
                                }).marginOnly(right: 14.w, left: 6.w),
                              ],
                            )),
                        Row(
                          children: videoTypes.map((v) {
                            return InitButton(videoType, v['name'] as String,
                                v['type'] as int, 3);
                          }).toList(),
                        ),
                      ],
                    ).padding(EdgeInsets.only(left: 14.w))
                  ],
                ),
              ))),
      body: Stack(
        children: [
          Positioned.fill(
              top: 10.w,
              child: KeepAliveWrapper(
                child: FloatingBackToTopScaffold(
                  scrollController: _scrollController,
                  scrollThreshold: 1.sh,
                  body: RefreshIndicator(
                    onRefresh: () => Future.sync(
                      () => _pagingController.refresh(),
                    ),
                    child: PagedGridView(
                      scrollController: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      showNewPageProgressIndicatorAsGridChild: false,
                      showNewPageErrorIndicatorAsGridChild: false,
                      showNoMoreItemsIndicatorAsGridChild: false,
                      padding: EdgeInsets.only(
                          left: 14.w, right: 14.w, top: 20.w, bottom: 8.w),
                      pagingController: _pagingController,
                      builderDelegate:
                          PagedChildBuilderDelegate<VideoBaseModel>(
                              noMoreItemsIndicatorBuilder: (_) {
                        return const NoMore();
                      }, noItemsFoundIndicatorBuilder: (_) {
                        return const NoData();
                      }, itemBuilder: (context, value, index) {
                        if (isListStyle) {
                          return VideoBaseCell.big(
                            video: value,
                            imageHeight: 186.w,
                          );
                        } else {
                          return VideoBaseCell.small(video: value);
                        }
                      }),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisSpacing: 14.w,
                          crossAxisSpacing: 8.w,
                          crossAxisCount: isListStyle ? 1 : 2,
                          childAspectRatio:
                              isListStyle ? 372 / 211 : 182 / 146),
                    ),
                  ),
                ),
              )),
          Positioned(
            right: 0,
            child: Container(
              width: 24.w,
              height: 58.w,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              decoration: BoxDecoration(
                  color: COLOR.color_D8201D,
                  borderRadius:
                      BorderRadius.horizontal(left: Radius.circular(8.r))),
              child: Text(
                isListStyle ? "双列" : "单列",
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ).onOpaqueTap(() {
              setState(() {
                isListStyle = !isListStyle;
              });
            }),
          )
        ],
      ),
    );
  }

  void scrollToIndex(int index) {
    final key = itemKeys[index];
    final context = key.currentContext;
    if (context == null) return;

    final box = context.findRenderObject() as RenderBox;
    final position = _horScrollCtr.position;

    // 计算item在ListView中的相对位置
    final itemOffset = box.localToGlobal(Offset.zero).dx - position.pixels;
    final viewportWidth = position.viewportDimension;
    final itemWidth = box.size.width;

    // 计算需要的滚动量
    double targetOffset;
    if (itemOffset < 0) {
      // item在左侧不可见区域
      targetOffset = position.pixels + itemOffset;
    } else if (itemOffset + itemWidth > viewportWidth) {
      // item在右侧不可见区域
      targetOffset = position.pixels + (itemOffset + itemWidth - viewportWidth);
    } else {
      // item已经在可见区域
      return;
    }

    _horScrollCtr.animateTo(
      targetOffset,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  OverlayEntry? _overlayEntry;

  void showFilterSheet(BuildContext context, ValueCallback<String>? callBack) {
    // final context = buildContext; // 确保你在widget树中有合适的context访问权限
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 0, // 根据需要调整顶部位置
        right: 0, // 从右侧弹出
        child: Material(
          color: Colors.transparent,
          child: AnimatedPadding(
            // 使用AnimatedPadding来控制显示和隐藏动画
            padding: MediaQuery.of(context).viewInsets +
                EdgeInsets.only(right: _overlayEntry == null ? 1.0 : 0.0),
            // 控制初始隐藏状态
            duration: const Duration(milliseconds: 300),
            // 动画时长
            child: Row(
              children: [
                Expanded(
                    child: Container(
                  color: COLOR.black.withOpacity(0.4),
                  width: 98.w,
                  height: Get.height,
                )).onTap(() {
                  _overlayEntry!.remove();
                  _overlayEntry = null;
                }),
                Container(
                  width: 302.w,
                  // 宽度
                  height: MediaQuery.of(context).size.height,
                  // 高度，根据需要调整
                  padding: EdgeInsets.only(left: 20.w, top: kIsWeb ? 15 : 44.w),
                  color: const Color(0xff343439),
                  // 背景颜色
                  child: SingleChildScrollView(
                      child: Column(
                    children: [
                      Row(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '筛选',
                              style: TextStyle(
                                color: COLOR.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18.w,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Image.asset(
                            Assets.iconClose,
                            width: 18.w,
                          ).onTap(() {
                            _overlayEntry!.remove();
                            _overlayEntry = null;
                          }).marginRight(12.w)
                        ],
                      ).marginBottom(4.w),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 20.w,
                          height: 3.w,
                          decoration: BoxDecoration(
                              color: const Color(0xffdd001b),
                              borderRadius: BorderRadius.circular(3.r)),
                        ),
                      ),
                      SizedBox(height: 30.w),
                      Wrap(
                        spacing: 12.w,
                        runSpacing: 12.w,
                        children: tags.map((e) {
                          return Builder(builder: (context) {
                            return Container(
                              alignment: Alignment.center,
                              width: 82.w,
                              height: 38.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.w),
                                color: tagsTitle.value == e.tagsTitle
                                    ? const Color(0xfff62443)
                                    : const Color(0xff292933),
                              ),
                              child: Text(
                                "${e.tagsTitle}",
                                style: TextStyle(
                                  color: COLOR.white,
                                  fontSize: 13.w,
                                  fontWeight: tagsTitle.value == e.tagsTitle
                                      ? FontWeight.bold
                                      : null,
                                ),
                              ),
                            ).onTap(() {
                              callBack?.call(e.tagsTitle ?? "");
                              _overlayEntry!.remove();
                              _overlayEntry = null;
                            });
                          });
                        }).toList(),
                      ),
                    ],
                  )),
                )
              ],
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_overlayEntry!); // 将Overlay插入到Overlay中显示
  }
}
