import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/ad_banner/insert_ad.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/views/community/controllers/info_promotion_list_page_controller.dart';
import 'package:mitao_app/views/community/views/Info_promotion_cell.dart';

class InfoPromotionListPage extends StatefulWidget {
  final int dataType;
  final int userId;
  final String classifyId;

  const InfoPromotionListPage({
    super.key,
    required this.dataType,
    required this.userId,
    required this.classifyId,
  });

  @override
  State createState() => _InfoPromotionListPageState();
}

class _InfoPromotionListPageState extends State<InfoPromotionListPage> {
  @override
  void initState() {
    final classifyId = widget.classifyId;
    Get.lazyPut(
        () => InfoPromotionListPageController(
              dataType: widget.dataType,
              userId: widget.userId,
              classifyId: classifyId,
            ),
        tag: classifyId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final classifyId = widget.classifyId;
    final controller =
        Get.find<InfoPromotionListPageController>(tag: classifyId);
    return BaseRefreshWidget(
      controller,
      child: GetBuilder<InfoPromotionListPageController>(
        id: classifyId,
        tag: classifyId,
        builder: (_) {
          return ListView.builder(
              itemCount: _.infoPromotionList.isNotEmpty
                  ? _.infoPromotionList.length
                  : 1,
              itemBuilder: (context, index) {
                if (_.infoPromotionList.isNotEmpty) {
                  if (index > 0 &&
                      _.intervalNum > 0 &&
                      (index + 1) % _.intervalNum == 0) {
                    return Column(
                      children: [
                        InfoPromotionCell(
                          dataType: widget.dataType,
                          data: _.infoPromotionList[index],
                        ),
                        InsertAd(
                          adress: AdPlaceNameEnum.COMMUNITY_COMICS,
                        ).marginOnly(bottom: 20.w),
                      ],
                    );
                  }
                  return InfoPromotionCell(
                    data: _.infoPromotionList[index],
                    dataType: widget.dataType,
                  );
                } else {
                  return const NoData().marginOnly(top: 200.w);
                }
              }).marginOnly(top: 9.w);
        },
      ),
    );
  }
}
