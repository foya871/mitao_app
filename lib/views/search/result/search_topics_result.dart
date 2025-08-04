/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-09 09:23:30
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-10 16:37:52
 * @FilePath: /mitao_app/lib/src/views/search/result/search_comics_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/comics/comics_cell.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/components/back_to_top/floating_back_to_top_scaffold.dart';
import 'package:mitao_app/components/text_view.dart';

import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/search/search_res_model.dart';
import 'package:mitao_app/model/search/search_topic_model.dart';
import 'package:mitao_app/model/search/search_user_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';

import 'package:mitao_app/views/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../assets/assets.dart';
import '../../../model/community/community_topic_model.dart';

class SearchTopicsResult extends StatefulWidget {
  final int searchType;
  const SearchTopicsResult({super.key, required this.searchType});

  @override
  State<SearchTopicsResult> createState() => _SearchTopicsResult();
}

class _SearchTopicsResult extends State<SearchTopicsResult> {
  final _pageSize = 15;
  final _scrollController = ScrollController();
  final PagingController<int, SearchTopicModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();
  Future _initListData(int pageKey) async {
    final result = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);

    final isLastPage = result.topicList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result.topicList ?? []);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result.topicList ?? [], nextPageKey as int?);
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
          child: PagedListView(
            scrollController: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<SearchTopicModel>(
                noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return Container(
                height: 45.w,
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 15.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ImageView(
                      src: value.logo ?? "",
                      width: 45.w,
                      height: 45.w,
                      fit: BoxFit.cover,
                      defaultPlace: Assets.avatarplaceholer,
                      borderRadius: BorderRadius.circular(6.w),
                    ).marginRight(5.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            child: TextView(
                              text: "#${value.name}",
                              fontSize: 12.sp,
                              color: COLOR.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextView(
                            text: "${value.postNum}帖子· ${value.participate}浏览",
                            fontSize: 10.sp,
                            color: COLOR.color_666666,
                            fontWeight: FontWeight.w400,
                          ).marginTop(2.w)
                        ],
                      ),
                    ),
                    _button(value, index),
                  ],
                ),
              ).onOpaqueTap(() {
                Get.toTopicDetail(name: value.name ?? "");
              });
            }),
          ),
        ),
      ),
    );
  }

  Widget _button(SearchTopicModel model, int index) {
    final isAttention = model.subscribe ?? false;
    return GestureDetector(
      onTap: () async {
        SmartDialog.showLoading(msg: '操作中...');
        if (isAttention) {
          await searchvc.cancelTopic(topicId: model.id ?? "");
        } else {
          await searchvc.joinTopic(topicId: model.id ?? "");
        }
        model.subscribe = !isAttention;
        //controller.list.value[index].isAttention = !isAttention;
        SmartDialog.dismiss();
        setState(() {});
      },
      child: Container(
        width: 70.w,
        height: 25.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isAttention ? Colors.white : COLOR.color_FF4340,
          border: isAttention
              ? Border.all(color: COLOR.color_FFB5B5, width: 1)
              : null,
          borderRadius: BorderRadius.circular(19.w),
        ),
        child: TextView(
          text: isAttention ? "退出" : "加入",
          fontSize: 12.sp,
          color: isAttention ? COLOR.color_FF4340 : COLOR.white,
        ),
      ),
    );
  }
}
