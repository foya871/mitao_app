/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-26 19:24:12
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-10-24 14:30:31
 * @FilePath: /mitao_app/lib/src/components/comics/comics_station.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';

import 'package:mitao_app/components/comics/comics_cell.dart';

import 'package:mitao_app/model/comics/comics_station.dart';
import 'package:mitao_app/routes/routes.dart';

import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';

import 'package:mitao_app/views/comics/comics_stationmore.dart';

import '../../assets/styles.dart';

class ComicsStation extends StatelessWidget {
  final ComicsStationModel station;
  const ComicsStation({super.key, required this.station});

  Widget initStationTitle(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '${station.stationName}',
            style: TextStyle(
                color: COLOR.hexColor('#333333'),
                fontSize: 18.w,
                fontWeight: FontWeight.w600),
          ),
          Image.asset('assets/comics/ic_more.png', width: 7.w),
        ],
      ).onOpaqueTap(() {
        _tapStation(context);
      }),
    );
  }

  /// 整行响应事件
  void _tapStation(BuildContext context) {
    if (station.type == 4) {
      Get.toNamed(Routes.adultGameListByCollection);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ComicsStationmore(
          stationId: station.stationId!,
          title: '${station.stationName}',
        ),
      ),
    );
  }

  // 四宫格
  Widget initStation2() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 8.w,
      runSpacing: 14.w,
      children: station.comicsBaseList!.map((v) {
        return ComicsCell(
          width: 182,
          height: 137,
          comics: v,
        );
      }).toList(),
    );
  }

  List<Widget> initChild() {
    List<Widget> children = [];
    if (station.comicsBaseList!.isEmpty) return [const SizedBox.shrink()];
    for (var i = 0; i < station.comicsBaseList!.length; i++) {
      if (i == 0) {
        children.add(ComicsCell(
          width: 372,
          height: 186,
          comics: station.comicsBaseList![0],
        ));
      } else {
        children.add(ComicsCell(comics: station.comicsBaseList![i]));
      }
    }
    return children;
  }

  //一大三小
  Widget initStation3() {
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 7.w,
      runSpacing: 14.w,
      children: initChild(),
    );
  }

  //宫格
  Widget initStation1() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 7.w,
      runSpacing: 14.w,
      children: station.comicsBaseList!.map((v) {
        return ComicsCell(
          comics: v,
        );
      }).toList(),
    );
  }

  //游戏
  Widget initStationGame() {
    return Container(
        padding: EdgeInsets.only(left: 14.w),
        height: 164.w,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: station.gameResList!.length,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                margin: EdgeInsets.only(right: 8.w),
                width: 300.w,
                height: 164.w,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                    borderRadius: Styles.borderRadius.m,
                    color:
                        COLOR.hexColor(index % 2 == 0 ? '#69DCAB' : '#79B4F6')),
                child: Column(
                  children: [
                    Container(
                      width: 274.w,
                      height: 117.w,
                      margin: EdgeInsets.only(bottom: 7.5.w, top: 10.w),
                      clipBehavior: Clip.hardEdge,
                      decoration:
                          BoxDecoration(borderRadius: Styles.borderRadius.m),
                      child: ImageView(
                        src: station.gameResList![index].coverPicture!,
                        fit: BoxFit.fill,
                      ),
                    ),
                    SizedBox(
                      width: 274.w,
                      child: Text(
                        '${station.gameResList![index].gameName}',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 14.w, color: Colors.white),
                      ),
                    )
                  ],
                ),
              ).onTap(() {
                Get.toGameDetail(station.gameResList![index].gameId!);
              });
            }));
  }

  Widget initSattion(int v) {
    if (v == 1) return initStation1();
    if (v == 2) return initStation2();
    if (v == 3) return initStation3();
    return initStationGame();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.w),
      child: Column(
        children: [
          initStationTitle(context),
          Padding(padding: EdgeInsets.only(bottom: 12.w)),
          initSattion(station.type!),
        ],
      ),
    );
  }
}
