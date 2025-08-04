import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../utils/extension.dart';
import '../../controllers/station/station_detail_with_ranking_page_controller.dart';

class StationDetailWithRankingPage
    extends GetView<StationDetailWithRankdingPageController> {
  const StationDetailWithRankingPage({super.key});

  Widget _buildBody() {
    return BaseRefreshSimpleWidget(
      controller,
      useRefreshLocator: true,
      enableLoad: false, // 没有分页
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 130.w,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              //可替换BackgroundFlexibleSpaceBar
              background: Image.asset(
                Assets.homeRankDetailBg,
                fit: BoxFit.fill,
              ),
              title: Text(
                '-${controller.station.stationName}-',
                style: TextStyle(
                  color: Styles.color.whiteText,
                  fontSize: Styles.fontSize.lm,
                ),
              ),
              centerTitle: true,
            ),
          ),
          const HeaderLocator.sliver(),
          SizedBox(height: 12.w).sliver,
          Obx(
            () => NoDataSliverList.separated(
              itemCount: controller.data.length,
              itemBuilder: (ctx, i) => VideoBaseCell.big(
                video: controller.data[i].video,
                rank: controller.data[i].rank,
              ),
              separatorBuilder: (ctx, i) => SizedBox(height: 12.w),
              noData: controller.dataInited,
            ).sliverPaddingHorizontal(14.w),
          ),
          const FooterLocator.sliver(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(body: _buildBody());
}
