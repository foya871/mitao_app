/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 09:02:43
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-23 16:55:53
 * @FilePath: /mitao_app/lib/src/views/search/search_history.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:mitao_app/views/search/search_controller.dart';

import 'package:mitao_app/routes/routes.dart';

import 'package:mitao_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHistory extends StatefulWidget {
  const SearchHistory({
    super.key,
  });

  @override
  State<SearchHistory> createState() => _SearchHistory();
}

class _SearchHistory extends State<SearchHistory> {
  final searchvc = Get.find<SearchPageController>();

  void handleClear() {
    searchvc.clearHistory();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: EdgeInsets.only(top: 20.w)),
        Flex(
          direction: Axis.horizontal,
          children: [
            Expanded(
                child: Text(
              '历史记录',
              style: TextStyle(
                color: COLOR.hexColor('#333333'),
                fontSize: 16.w,
              ),
            )),
            GestureDetector(
              onTap: handleClear,
              child: Image.asset(
                'assets/search/ic_clear.png',
                width: 16.w,
                height: 17.w,
              ),
            )
          ],
        ),
        Padding(padding: EdgeInsets.only(bottom: 10.w)),
        Obx(() {
          return Wrap(
            spacing: 8.w,
            runSpacing: 10.w,
            alignment: WrapAlignment.start,
            children: searchvc.history
                .map((e) => GestureDetector(
                      onTap: () {
                        searchvc.addHistory(e);
                        Get.toNamed(Routes.searchresult,
                            arguments: {'word': e, 'searchType': '1'});
                      },
                      child: Container(
                        height: 30.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 6.w),
                        decoration: BoxDecoration(
                            color: COLOR.hexColor('#eeeeee'),
                            borderRadius: BorderRadius.circular(4.w)),
                        child: Text(
                          e,
                          style: TextStyle(
                              color: COLOR.hexColor('#666666'), fontSize: 12.w),
                        ),
                      ),
                    ))
                .toList(),
          );
        })
      ],
    );
  }
}
