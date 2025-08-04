import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/base_page/base_error_widget.dart';
import '../../../../components/base_page/base_loading_widget.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../../components/no_more/no_data_masonry_grid_view.dart';
import '../../../../model/video_base_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import '../../../short_video_player/short_video_list/short_video_list_cell.dart';
import '../../controllers/dou_yin_tab_discover_controller.dart';

class DouYinTabDiscover extends GetView<DouYinTabDiscoverController> {
  final double topHeight;
  const DouYinTabDiscover({super.key, required this.topHeight});

  Widget _buildTabBar() {
    return TabBar(
      tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
      indicatorColor: Colors.transparent,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      labelStyle: TextStyle(
          color: COLOR.white, fontWeight: FontWeight.bold, fontSize: 14.w),
      unselectedLabelStyle: TextStyle(
        color: COLOR.white.withOpacity(0.5),
        fontSize: 14.w,
      ),
      dividerColor: Colors.transparent,
      dividerHeight: 0,
      padding: EdgeInsets.zero,
      labelPadding: EdgeInsets.symmetric(horizontal: 15.w),
    );
  }

  Widget _buildTabBarView(BuildContext context) {
    return TabBarView(
      children: controller.tabs.mapIndexed((i, e) {
        final tabKey = BaseRefreshTabIndexKey(i);
        return BaseRefreshTabWidget(
          controller,
          tabKey: tabKey,
          headerFootColor: COLOR.white,
          child: Obx(
            () {
              final data = controller.getData<VideoBaseModel>(tabKey);
              final dataInited = controller.dataInited(tabKey);
              return MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: NoDataMasonryGridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8.w,
                  crossAxisSpacing: 4.w,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final v = data[index];
                    final h =
                        v.height! == 0 ? 273.w : v.height! / v.width! * 173.w;
                    return ShortVideoListCell(
                      width: 183.w,
                      imageHeight: h,
                      model: v,
                      titleColor: COLOR.white,
                    ).onOpaqueTap(() {
                      Get.toShortVideoPlay(data, initVideoId: v.videoId);
                    });
                  },
                  noData: dataInited,
                ).marginHorizontal(14.w),
              );
            },
          ),
        ).keepAlive;
      }).toList(),
    );
  }

  Widget _buildBody(BuildContext context) {
    return DefaultTabController(
      length: controller.tabs.length,
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _buildTabBar(),
          ),
          Expanded(child: _buildTabBarView(context)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,
        padding: EdgeInsets.only(top: topHeight),
        child: controller.obx(
          (_) => _buildBody(context),
          onLoading: const BaseLoadingWidget(),
          onError: (_) => BaseErrorWidget(onTap: controller.fetchTags),
        ),
      ),
    );
  }
}
