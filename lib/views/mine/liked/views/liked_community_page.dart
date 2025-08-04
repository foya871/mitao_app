import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/views/community/views/community_cell.dart';

import '../../../../components/no_more/no_more.dart';
import 'liked_community_controller.dart';

class LikedCommunityPage extends StatelessWidget {
  const LikedCommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LikedCommunityController>(
        init: LikedCommunityController(),
        builder: (controller) {
          return KeepAliveWrapper(
            child: EasyRefresh(
              onRefresh: () => controller.pagingController.refresh(),
              child: PagedListView<int, CommunityModel>(
                pagingController: controller.pagingController,
                builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
                    noMoreItemsIndicatorBuilder: (_) {
                  return const NoMore();
                }, noItemsFoundIndicatorBuilder: (_) {
                  return const NoData();
                }, itemBuilder: (context, community, index) {
                  return CommunityCell(
                      data: community,
                      isAttentionType: true,
                      hideTopView: false);
                }),
              ),
            ),
          );
        });
  }
}
