import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../assets/styles.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../generate/app_image_path.dart';
import 'controller/edit_userinfo_controller.dart';
import 'edit_user_head_page.dart';

///编辑资料
class EditUserInfoPage extends StatelessWidget {
  const EditUserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;
    final controller = Get.find<EditUserInfoController>();

    void onClick(int index) {
      switch (index) {
        case 1:
          Navigator.pop(context);
          break;
        case 2:
          Get.toNamed(Routes.editusername);
          break;
        case 3:
          Get.toNamed(Routes.edituserintroduction);
          break;
        case 5:
          Get.back();
          Get.toNamed(Routes.loginregist);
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
            color: Colors.grey,
          ),
          onPressed: () => onClick(1),
        ),
        title: Text("编辑个人资料",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor('#333333'),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            )),
        centerTitle: true,
        // actions: [
        //   Container(
        //     padding: EdgeInsets.only(right: 16.w),
        //     child: Text("保存",
        //         textAlign: TextAlign.center,
        //         style: TextStyle(
        //           color: COLOR.hexColor('#333333'),
        //           fontSize: 14.sp,
        //           fontWeight: FontWeight.w600,
        //         )),
        //   ),
        // ],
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
      body: Container(
        padding:
            EdgeInsets.only(top: 60.w, left: 20.w, right: 20.w, bottom: 30.w),
        width: double.maxFinite,
        height: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EditUserHeadPage(),
                  Padding(padding: EdgeInsets.only(top: 40.w)),
                  InkWell(
                    highlightColor: bgColor,
                    splashColor: bgColor,
                    onTap: () => onClick(2),
                    child: _buldChildContent(
                        "昵称", "${controller.userInfo.nickName}", "#333333"),
                  ),
                  Padding(padding: EdgeInsets.only(top: 30.w)),
                  InkWell(
                    highlightColor: bgColor,
                    splashColor: bgColor,
                    onTap: () => onClick(3),
                    child: _buldChildContent(
                        "简介",
                        controller.userInfo.personSign.isEmpty
                            ? "请输入30个字内的签名…"
                            : controller.userInfo.personSign,
                        controller.userInfo.personSign.isEmpty
                            ? "#999999"
                            : "#333333"),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => onClick(5),
              highlightColor: bgColor,
              splashColor: bgColor,
              child: Container(
                width: double.maxFinite,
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
                      "切换账号",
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
        ),
      ),
    );
  }

  Widget _buldChildContent(String title, String content, String colorTxt) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Flex(
                direction: Axis.horizontal,
                children: [
                  SizedBox(
                    width: 60.w,
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: COLOR.hexColor('#333333'),
                      ),
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(left: 14.w)),
                  Expanded(
                    child: Text(
                      content,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: COLOR.hexColor(colorTxt),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Image.asset(
              AppImagePath.mine_img_hide_apps_more,
              width: 7.w,
              height: 12.w,
            ),
          ],
        ),
      ],
    );
  }
}
