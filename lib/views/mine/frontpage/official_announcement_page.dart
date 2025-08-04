import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/utils/context_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';
import '../../../generate/app_image_path.dart';
import 'controller/announcement_list_controller.dart';

class OfficialAnnouncementPage extends GetView<AnnouncementListController> {
  const OfficialAnnouncementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    void onClick(int index) {
      switch (index) {
        case 1:
          Navigator.pop(context);
          break;
      }
    }

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        leading: IconButton(
          iconSize: 20.w,
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
          onPressed: () => onClick(1),
        ),
        title: Text("官方公告",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17.sp,
              fontWeight: FontWeight.w500,
            )),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: COLOR.hexColor("#4d393549"))),
            ),
          ),
        ),
      ),
      body: BaseRefreshWidget(controller, child: _buildContent()),
    );
  }

  Widget _buildContent() {
    return Obx(
      () => Container(
        padding:
            EdgeInsets.only(left: 10.w, right: 10.w, top: 15.w, bottom: 15.w),
        width: double.maxFinite,
        child: CustomScrollView(
          slivers: <Widget>[
            SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
              return _buildImgTxt(index);
            }, childCount: controller.annnews.length)),
          ],
        ),
      ),
    );
  }

  Widget _buildImgTxt(int index) {
    return Container(
      padding: EdgeInsets.only(bottom: 24.w),
      width: double.maxFinite,
      child: Flex(
        direction: Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            AppImagePath.mine_img_annews_tips,
            width: 44.w,
            height: 44.w,
          ),
          Padding(padding: EdgeInsets.only(left: 8.w)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flex(
                  direction: Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Text(
                        controller.annnews.value[index].name ?? "官方公告",
                        style: TextStyle(color: Colors.white, fontSize: 14.sp),
                      ),
                    ),
                    Text(
                      Utils.dateFmt(
                          controller.annnews.value[index].startTime ?? ""),
                      style: TextStyle(
                          color: COLOR.hexColor('#a1a2a7'), fontSize: 12.sp),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.only(top: 9.w)),
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: COLOR.hexColor('#ffffff'),
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  width: double.maxFinite,
                  child: Text.rich(
                    TextSpan(
                      children: contextLink(
                          controller.annnews.value[index].content ?? "",
                          TextStyle(
                              color: COLOR.hexColor('#ccffffff'),
                              fontSize: 13.sp)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
