/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 20:27:20
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-30 11:01:36
 * @FilePath: /mitao_app/lib/src/views/comics/comics_entrys.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/divider/default_divider.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/views/app_service.dart';
import 'package:mitao_app/utils/color.dart';

class ComicsEntrys extends StatelessWidget {
  final EdgeInsets? iconsMargin;
  final EdgeInsets? margin;

  const ComicsEntrys({super.key, this.margin, this.iconsMargin});

  ComicsEntrys.def({super.key})
      : margin = EdgeInsets.symmetric(horizontal: 14.w, vertical: 18.w),
        iconsMargin = EdgeInsets.zero;

  @override
  Widget build(BuildContext context) {
    final entrys = [
      {'name': '趣玩AI', 'ic': 'assets/comics/ic_ai.gif', 'page': ""},
      {'name': '抖音', 'ic': 'assets/comics/dy.gif', 'page': Routes.douYin},
      {
        'name': '社工查档',
        'ic': 'assets/comics/un_box.png',
        'page': Routes.unboxPage
      },
      {
        'name': '成人游戏',
        'ic': 'assets/comics/ic_yx.png',
        'page': Routes.adultGameListByCollection
      },
      {'name': '成人小说', 'ic': 'assets/comics/ic_xs.png', 'page': Routes.novel},
      // {'name': '免费福利', 'ic': 'assets/comics/ic_fl.png', 'page': Routes.welfare},
    ];
    return Container(
      margin: margin,
      child: Column(
        children: [
          Container(
            margin: iconsMargin,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: entrys
                  .map((v) => GestureDetector(
                        onTap: () {
                          if (v['name'] == '趣玩AI' &&
                              Get.find<AppService>().aiEntrance.isMaintain) {
                          jump2Ai();
                            return;
                          }
                          Get.toNamed(v['page']!);
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              v['ic']!,
                              width: 44.w,
                              height: 44.w,
                            ),
                            Padding(padding: EdgeInsets.only(bottom: 6.w)),
                            Text(
                              v['name']!,
                              style: TextStyle(
                                  color: COLOR.hexColor('#333333'),
                                  fontSize: 12.w),
                            )
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),
          SizedBox(height: 18.w),
          const DefaultDivider()
        ],
      ),
    );
  }
}
