import 'dart:io';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/views/mine/frontpage/controller/change_desktop_controller.dart';

import '../../../../assets/styles.dart';
import '../../../../utils/color.dart';
import 'change_icon_pop.dart';

/// 设置桌面图标
class SetPrivacyIconPage extends StatelessWidget {
  const SetPrivacyIconPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    void onBackClick() {
      Navigator.pop(context);
    }

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        leading: IconButton(
          iconSize: 20.w,
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.grey,
          ),
          onPressed: () => onBackClick(),
        ),
        title: Text("设置桌面隐私图标",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor('#333333'),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            )),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            decoration: BoxDecoration(
              border:
                  Border(bottom: BorderSide(color: COLOR.hexColor("#F0F0F0"))),
            ),
          ),
        ),
      ),
      body: GetBuilder<ChangeDesktopController>(
          init: ChangeDesktopController(),
          builder: (topController) {
            return ChangeDesktopChild(topController);
          }),
    );
  }
}

class ChangeDesktopChild extends StatefulWidget {
  final ChangeDesktopController topController;

  const ChangeDesktopChild(this.topController, {super.key});

  @override
  State<StatefulWidget> createState() => ChangeDesktopChildState(topController);
}

class ChangeDesktopChildState extends State<ChangeDesktopChild> {
  final ChangeDesktopController topController;

  ChangeDesktopChildState(this.topController);

  void onClick(int index) {
    setState(() {
      topController.index.value = index;
    });
  }

  void onSaveClick() {
    if (topController.index < 1) {
      EasyToast.show('请选择图标');
      return;
    }
    SmartDialog.showLoading(
      msg: "",
      animationBuilder: (controller, child, animationParam) {
        return ChangeIconPop(
          tap: () {
            topController.changeIcon(topController.index.value);
            SmartDialog.dismiss();
          },
        );
      },
      alignment: Alignment.center,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:
            EdgeInsets.only(left: 10.w, right: 10.w, top: 36.w, bottom: 30.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                InkWell(
                  onTap: () => onClick(99),
                  child: Stack(
                    children: [
                      Image.asset(
                        'assets/mine/img_change_desktop_main.png',
                        width: 72.w,
                        height: 72.w,
                      ),
                      Visibility(
                        visible: topController.index.value == 99,
                        child: Image.asset(
                          'assets/mine/img_change_icon_border.png',
                          width: 72.w,
                          height: 72.w,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "片多多",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: COLOR.hexColor('#333333'),
                  ),
                ),
              ],
            ),
            Padding(padding: EdgeInsets.only(top: 24.w)),
            Flex(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              direction: Axis.horizontal,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => onClick(2),
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/mine/img_change_desktop_two.png',
                            width: 72.w,
                            height: 72.w,
                          ),
                          Visibility(
                            visible: topController.index.value == 2,
                            child: Image.asset(
                              'assets/mine/img_change_icon_border.png',
                              width: 72.w,
                              height: 72.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "网易云",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 56.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => onClick(3),
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/mine/img_change_desktop_three.png',
                            width: 72.w,
                            height: 72.w,
                          ),
                          Visibility(
                            visible: topController.index.value == 3,
                            child: Image.asset(
                              'assets/mine/img_change_icon_border.png',
                              width: 72.w,
                              height: 72.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "球球英雄",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 56.w),
                Column(
                  children: [
                    InkWell(
                      onTap: () => onClick(1),
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/mine/img_change_desktop_one.png',
                            width: 72.w,
                            height: 72.w,
                          ),
                          Visibility(
                            visible: topController.index.value == 1,
                            child: Image.asset(
                              'assets/mine/img_change_icon_border.png',
                              width: 72.w,
                              height: 72.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "计算器",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(padding: EdgeInsets.only(top: 24.w)),
            Flex(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              direction: Axis.horizontal,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => onClick(4),
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/mine/img_change_desktop_four.png',
                            width: 72.w,
                            height: 72.w,
                          ),
                          Visibility(
                            visible: topController.index.value == 4,
                            child: Image.asset(
                              'assets/mine/img_change_icon_border.png',
                              width: 72.w,
                              height: 72.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "图片处理",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 70.w),
                Column(
                  children: [
                    InkWell(
                      onTap: () => onClick(5),
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/mine/img_change_desktop_five.png',
                            width: 72.w,
                            height: 72.w,
                          ),
                          Visibility(
                            visible: topController.index.value == 5,
                            child: Image.asset(
                              'assets/mine/img_change_icon_border.png',
                              width: 72.w,
                              height: 72.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "第五人格",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(padding: EdgeInsets.only(top: 24.w)),
            Flex(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              direction: Axis.horizontal,
              children: [
                Column(
                  children: [
                    InkWell(
                      onTap: () => onClick(6),
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/mine/img_change_desktop_two.png',
                            width: 72.w,
                            height: 72.w,
                          ),
                          Visibility(
                            visible: topController.index.value == 6,
                            child: Image.asset(
                              'assets/mine/img_change_icon_border.png',
                              width: 72.w,
                              height: 72.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "网易云",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 70.w),
                Column(
                  children: [
                    InkWell(
                      onTap: () => onClick(7),
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/mine/img_change_desktop_three.png',
                            width: 72.w,
                            height: 72.w,
                          ),
                          Visibility(
                            visible: topController.index.value == 7,
                            child: Image.asset(
                              'assets/mine/img_change_icon_border.png',
                              width: 72.w,
                              height: 72.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "球球英雄",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(padding: EdgeInsets.only(top: 24.w)),
            InkWell(
              onTap: () => onSaveClick(),
              child: Container(
                width: double.maxFinite,
                margin: EdgeInsets.symmetric(horizontal: 22.w),
                height: 40.w,
                decoration: BoxDecoration(
                  color: COLOR.hexColor('#F52443'),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Flex(
                  direction: Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "确认选择",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
