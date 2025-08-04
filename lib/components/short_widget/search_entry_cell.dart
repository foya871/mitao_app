/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-16 20:25:17
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-22 20:23:37
 * @FilePath: /mitao_app/lib/src/components/short_widget/search_entry_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../assets/assets.dart';
import '../../assets/styles.dart';
import '../../routes/routes.dart';
import '../../utils/extension.dart';

class SearchEntryCell extends StatelessWidget {
  final int searchType;
  const SearchEntryCell({super.key, required this.searchType});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38.w,
      decoration: BoxDecoration(
        color: Styles.color.inputBg,
        borderRadius: Styles.borderRadius.xxl,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '请输入你想搜索的内容',
              style: TextStyle(
                color: Styles.color.dustGrayText,
                fontSize: Styles.fontSize.s,
              ),
            ),
            Image.asset(
              Assets.iconSearch,
              width: 18.w,
              height: 18.w,
            ),
          ],
        ),
      ),
    ).onTap(() => Get.toNamed(Routes.search, arguments: searchType.toString()));
  }
}
