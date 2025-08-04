import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/community/community_topic_model.dart';
import '../../../utils/utils.dart';
import 'joined_group_page_controller.dart';

class JoinedGroupPage extends StatelessWidget {
  JoinedGroupPage({super.key}) : controller = Get.find<JoinedGroupPageController>();

  JoinedGroupPageController controller;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        builder: (controller) {
          return Scaffold(
            appBar: AppBarView(
              titleText: "加入的圈子",
              isShowBottomLine: true,
            ),
            body: _bodyViews(controller),
          );
        });
  }

  Widget _bodyViews(JoinedGroupPageController controller) {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: false,
      enableLoad: false,
      child: SlidableAutoCloseBehavior(
        child: PagedListView<int, CommunityTopicModel>.separated(
          pagingController: controller.pagingController,
          builderDelegate:
              PagedChildBuilderDelegate(noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, item, index) {
            return _buildItem(controller, item, index);
            // return SlidableTopicItem(item, index);
          }),
          separatorBuilder: (BuildContext context, int index) {
            return Divider(
              height: 1,
              indent: 14.w,
              endIndent: 14.w,
              color: COLOR.color_F0F0F0,
            );
          },
        ),
      ),
    );
  }

  Widget _buildItem(JoinedGroupPageController controller,
      CommunityTopicModel item, int index) {
    return Slidable(
      key: ValueKey("$index"),
      endActionPane: ActionPane(
          motion: const ScrollMotion(),
          extentRatio: 85.w / Get.width,
          children: [
            SlidableAction(
              backgroundColor: COLOR.color_FE6063,
              foregroundColor: Colors.white,
              label: '删除',
              spacing: 0,
              onPressed: (BuildContext context) {
                controller.pagingController.itemList?.remove(item);
                controller.deleteItem(topicId: item.id ?? "");
                controller.update();
              },
            ),
          ]),
      child: _buildGroupCell(item, index),
    );
  }

  Widget _buildGroupCell(CommunityTopicModel model, int index) {
    return Container(
      height: 44.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 18.h, horizontal: 14.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            src: model.logo ?? "",
            width: 45.w,
            height: 45.w,
            fit: BoxFit.cover,
            defaultPlace: Assets.placeholer,
            borderRadius: BorderRadius.circular(6.w),
          ),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextView(
                    text: "#${model.name}",
                    fontSize: 12.sp,
                    color: COLOR.black,
                    fontWeight: FontWeight.w500,
                  ),
                  Text(
                    "${Utils.numFmtCh(model.postNum ?? 0)}帖子 · ${Utils.numFmtCh(model.participate ?? 0)}浏览",
                    style:
                        TextStyle(color: COLOR.color_666666, fontSize: 10.sp),
                  )
                ]).marginOnly(left: 12.w),
          ),
        ],
      ),
    ).onOpaqueTap(() async {
      await Get.toTopicDetail(name: model.name!);
      controller.pagingController.refresh();
    });
  }
}
