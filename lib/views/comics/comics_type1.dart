/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 20:19:03
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-18 16:47:46
 * @FilePath: /mitao_app/lib/src/views/comics/comics_type1.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/components/ad_banner/insert_ad.dart';
import 'package:mitao_app/components/comics/comics_station.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/short_widget/deduct_base_cell.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_station.dart';
import 'package:mitao_app/views/app_service.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';
import 'package:mitao_app/views/comics/comics_entrys.dart';

class ComicsType1 extends StatefulWidget {
  const ComicsType1({super.key});

  @override
  State<StatefulWidget> createState() => _ComicsType1();
}

class _ComicsType1 extends State<ComicsType1> {
  List<ComicsStationModel> _stations = [];

  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.STATION_INSERT);
  Future initdata() async {
    final stations = await httpInstance.get<ComicsStationModel>(
        url: '/comics/station/getComicsStations',
        complete: ComicsStationModel.fromJson);
    if (stations != null) {
      setState(() {
        _stations = stations;
      });
    }
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appService = Get.find<AppService>();
    return KeepAliveWrapper(
        child: CustomScrollView(slivers: [
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 5.w),
          child: const AdBanner(
            adress: AdPlaceNameEnum.INDEXBANNER,
          ),
        ),
      ),
      if (appService.deducts != null)
        SliverToBoxAdapter(
            child: Padding(
          padding: EdgeInsets.only(
              top: appService.deducts!.status == true ? 18.w : 0,
              left: 14.w,
              right: 14.w),
          child: DeductBaseCell(deducts: appService.deducts!),
        )),
      SliverToBoxAdapter(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 18.w),
          child:
              ComicsEntrys(iconsMargin: EdgeInsets.symmetric(horizontal: 9.w)),
        ),
      ),
      SliverList.builder(
          itemCount: _stations.length,
          itemBuilder: (context, index) {
            if (index > 0 &&
                intervalNum > 0 &&
                (index + 1) % intervalNum == 0) {
              return Column(
                children: [
                  ComicsStation(station: _stations[index]),
                  InsertAd(
                    adress: AdPlaceNameEnum.STATION_INSERT,
                  ),
                  Padding(padding: EdgeInsets.only(bottom: 20.w))
                ],
              );
            }
            return ComicsStation(station: _stations[index]);
          })
    ]));
  }
}
