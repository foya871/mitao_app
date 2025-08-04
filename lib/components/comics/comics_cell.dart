/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-26 19:13:05
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-24 20:15:38
 * @FilePath: /mitao_app/lib/src/components/comics/comics_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mitao_app/components/ImageView.dart';

import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_base.dart';
import 'package:mitao_app/model/comics/comics_details.dart';

import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/views/comics/comics_details.dart';

import '../../assets/styles.dart';

class ComicsCell extends StatefulWidget {
  final double width;
  final double height;
  final ComicsBaseModel comics;
  final bool isDetail;
  final bool isHome;
  const ComicsCell({
    super.key,
    this.width = 119,
    this.height = 162,
    this.isDetail = false,
    this.isHome = false,
    required this.comics,
  });

  @override
  State<StatefulWidget> createState() => _ComicsCell();
}

class _ComicsCell extends State<ComicsCell> {
  void showComicsDetail() async {
    ComicsDetailsModel details = await httpInstance.get<ComicsDetailsModel>(
        url: '/comics/base/info',
        queryMap: {'comicsId': widget.comics.comicsId},
        complete: ComicsDetailsModel.fromJson);

    showModalBottomSheet(
        // ignore: use_build_context_synchronously
        context: context,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: 800.w),
        backgroundColor: Colors.white,
        builder: (BuildContext context) {
          return SizedBox(
            width: 400.w,
            height: 700.w,
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        margin:
                            EdgeInsets.only(top: 30.w, left: 14.w, right: 14.w),
                        child: Row(
                          children: [
                            Text(details.comicsTitle!,
                                style: TextStyle(
                                    color: COLOR.hexColor('#333333'),
                                    fontSize: 18.w,
                                    fontWeight: FontWeight.w600))
                          ],
                        ),
                      ),
                      Container(
                        alignment: Alignment.centerLeft,
                        margin: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 5.w),
                        child: Text(
                          '${details.info}',
                          style: TextStyle(
                              color: COLOR.hexColor('#333333'), fontSize: 11.w),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 9.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                details.isEnd == true
                                    ? '第1话/共${details.chapterNewNum}话'
                                    : '更新至${details.chapterNewNum}话',
                                style: TextStyle(
                                    color: COLOR.hexColor('#333333'),
                                    fontSize: 14.w,
                                    fontWeight: FontWeight.w600)),
                            GestureDetector(
                              child: Row(
                                children: [
                                  Text('作品详情',
                                      style: TextStyle(
                                          color: COLOR.hexColor('#333333'),
                                          fontSize: 11.w)),
                                  Padding(padding: EdgeInsets.only(left: 4.w)),
                                  Image.asset(
                                    'assets/comics/ic_m.png',
                                    width: 12.w,
                                    height: 12.w,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 800.w,
                      )
                    ],
                  ),
                ),
                Positioned(
                    top: 18.w,
                    right: 18.w,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        'assets/comics/ic_close.png',
                        width: 14.w,
                        height: 14.w,
                      ),
                    ))
              ],
            ),
          );
        });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // if (widget.isHome) {
        //   showComicsDetail();
        //   return;
        // }
        if (widget.isDetail) {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => ComicsDetails(
                        comicsId: widget.comics.comicsId!,
                      )));
        } else {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ComicsDetails(
                        comicsId: widget.comics.comicsId!,
                      )));
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 8.w),
            width: widget.width.w,
            height: widget.height.w,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: Styles.borderRadius.m),
            child: ImageView(
              src: widget.comics.coverImg!,
              vertical: true,
            ),
          ),
          SizedBox(
            width: widget.width.w,
            child: Text(
              widget.comics.comicsTitle!,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: COLOR.hexColor('#333'), fontSize: 12.w),
            ),
          )
        ],
      ),
    );
  }
}
