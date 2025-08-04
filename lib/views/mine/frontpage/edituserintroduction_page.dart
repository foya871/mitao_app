import 'package:mitao_app/components/easy_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/common_permission_alert.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import 'controller/edit_userinfo_controller.dart';

///编辑简介
class EditUserIntroductionPage extends StatelessWidget {
  const EditUserIntroductionPage({super.key});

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
        title: Text("编辑个人资料",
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
      body: const EditUserPersignChild(),
    );
  }
}

class EditUserPersignChild extends StatefulWidget {
  const EditUserPersignChild({super.key});

  @override
  State<StatefulWidget> createState() => EditUserPersignChildState();
}

class EditUserPersignChildState extends State<EditUserPersignChild> {
  TextEditingController contentController = TextEditingController();
  final controller = Get.find<EditUserInfoController>();

  void onSaveClick() {
    if (contentController.text.isEmpty) {
      EasyToast.show('请输入简介信息');
      return;
    }
    if (!controller.us.isVIP) {
      permission_alert(Get.context!, desc: "您还不是会员,会员才可以修改！", oktitle: "去开通",
          okAction: () {
        Get.toNamed(Routes.vip);
      });
      return;
    }
    controller.postModifyInfo("", contentController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:
            EdgeInsets.only(left: 10.w, right: 10.w, top: 10.w, bottom: 30.w),
        height: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 360.w,
                    ),
                    child: TextField(
                      maxLines: null,
                      minLines: 7,
                      controller: contentController,
                      maxLength: 30,
                      style: TextStyle(
                        color: COLOR.hexColor('#333333'),
                        fontSize: 15.sp,
                      ),
                      decoration: InputDecoration(
                        hintText: controller.userInfo.personSign.isEmpty
                            ? '点击添加签名，让大家认识你…'
                            : controller.userInfo.personSign,
                        helperText: '简介最多30字',
                        hintStyle: TextStyle(
                          color: COLOR.hexColor('#999999'),
                          fontSize: 15.sp,
                        ),
                        helperStyle: TextStyle(
                          color: COLOR.hexColor('#999999'),
                          fontSize: 13.sp,
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: COLOR.hexColor('#F0F0F0'),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => onSaveClick(),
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
                      "保存",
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
