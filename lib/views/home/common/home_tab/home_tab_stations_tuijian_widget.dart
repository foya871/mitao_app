/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-15 18:58:08
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-18 15:39:21
 * @FilePath: /mitao_app/lib/src/views/home/common/home_tab/home_tab_stations_tuijian_widget.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/short_widget/deduct_base_cell.dart';
import '../../../app_service.dart';
import '../../../../utils/extension.dart';
import '../../../comics/comics_entrys.dart';
import 'home_tab_stations_tuijian_controller.dart';
import 'home_tab_stations_with_brush_widget.dart';

class HomeTabStationsTuijianWidget extends HomeTabStationsWithBrushWidget {
  const HomeTabStationsTuijianWidget({super.key, required super.controllerTag});

  @override
  HomeTabStationsTuijianController get controller =>
      Get.find<HomeTabStationsTuijianController>(tag: controllerTag);

  @override
  List<Widget> headSilversBuilder(BuildContext context) {
    final appService = Get.find<AppService>();
    return [
      if (appService.deducts != null) ...[
        DeductBaseCell(deducts: appService.deducts!)
            .baseMarginHorizontal
            .sliver,
        SizedBox(height: 10.w).sliver,
      ],
      ComicsEntrys(iconsMargin: EdgeInsets.symmetric(horizontal: 9.w))
          .baseMarginHorizontal
          .sliver
    ];
  }
}
