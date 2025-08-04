import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/divider/default_divider.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/content/content_actress_circle_portrait_cell.dart';
import '../../../../components/short_widget/content/content_actress_videos_cell.dart';
import '../../../../model/content_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/extension.dart';
import '../../controllers/content/content_actress_today_page_controller.dart';

class ContentActressTodayPage
    extends GetView<ContentActressTodayPageController> {
  const ContentActressTodayPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(title: const Text('今日更新女优'));
  }

  Widget _buildHotContent(List<ContentHotModel> hot) {
    return Column(
      children: [
        DefaultDivider(marginRight: 14.w, marginBottom: 18.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '热门女优',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: Styles.fontSize.m,
              ),
            ),
            Image.asset(Assets.iconRightArrow, width: 6.9.w, height: 12.3.w)
                .onTap(
              () => Get.toNamed(Routes.contentAv),
            ),
          ],
        ).marginRight(14.w),
        SizedBox(height: 13.w),
        SizedBox(
          height: 192.w,
          child: HeightedGridView(
            scrollDirection: Axis.horizontal,
            crossAxisCount: 2,
            itemCount: hot.length,
            itemBuilder: (ctx, i) => ContentActressCirclePortraitCell(hot[i]),
            rowSepratorBuilder: (ctx, i) => SizedBox(width: 16.w),
          ),
        )
      ],
    );
  }

  // data有两种类型
  Widget _buildCell(dynamic data) {
    if (data is ContentBaseModel) {
      return ContentActressVideosCell(
        model: data,
        profilePadding: EdgeInsets.only(right: 14.w),
      );
    } else if (data is List<ContentHotModel>) {
      return _buildHotContent(data);
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildBody() {
    return Column(
      children: [
        const DefaultDivider(),
        Expanded(
          child: BaseRefreshSimpleWidget.builder(
            controller,
            childBuilder: (context, physics) {
              return CustomScrollView(
                physics: physics,
                slivers: [
                  Obx(
                    () {
                      final data = controller.data;
                      return NoDataSliverList.separated(
                        itemCount: data.length,
                        itemBuilder: (ctx, i) => _buildCell(data[i]),
                        separatorBuilder: (ctx, i) => SizedBox(height: 20.w),
                        noData: controller.dataInited,
                      );
                    },
                  )
                ],
              ).baseMarginLt;
            },
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: _buildAppBar(),
        body: _buildBody(),
      );
}
