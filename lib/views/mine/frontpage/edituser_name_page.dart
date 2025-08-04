import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/easy_toast.dart';

import '../../../../assets/styles.dart';
import '../../../../utils/color.dart';
import '../edite_user_info/edite_user_info_controller.dart';

/// 编辑名字
class EdituserNamePage extends StatelessWidget {
  const EdituserNamePage({super.key});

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
        title: Text("用户标签",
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
      body: const EditUserNameChild(),
    );
  }
}

class EditUserNameChild extends StatefulWidget {
  const EditUserNameChild({super.key});

  @override
  State<StatefulWidget> createState() => EditUserNameChildState();
}

class EditUserNameChildState extends State<EditUserNameChild> {
  TextEditingController contentController = TextEditingController();
  FocusNode focusNode = FocusNode();

  // EditeUserInfoController  EditUserInfoController 一字之差
  final controller = Get.find<EditeUserInfoController>();

  @override
  void dispose() {
    focusNode.dispose();
    contentController.dispose();
    super.dispose();
  }

  void onSaveClick() {
    if (contentController.text.isEmpty) {
      EasyToast.show('请输入标签');
      return;
    }
    List<String> tags = contentController.text.split(" ");
    if (tags.length > 3) {
      EasyToast.show('标签最多3个');
      return;
    }
    if (tags.any((element) => element.length > 4)) {
      EasyToast.show('每个标签最多4个字');
      return;
    }
    focusNode.unfocus();
    controller.onSaveTags(tags);
    Future.delayed(const Duration(milliseconds: 100), () {
      Get.back();
    });

    // if (!controller.us.isVIP) {
    //   permission_alert(Get.context!, desc: "您还不是会员,会员才可以修改！", oktitle: "去开通",
    //       okAction: () {
    //     Get.toNamed(Routes.vip);
    //   });
    //   return;
    // }
    // controller.postModifyInfo(contentController.text, "");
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
                  Text(
                    "多个标签用空格分开",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: COLOR.hexColor('#333333'),
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 14.w)),
                  TextField(
                    focusNode: focusNode,
                    controller: contentController,
                    style: TextStyle(
                      color: COLOR.hexColor('#333333'),
                      fontSize: 15.sp,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: '请输入标签',
                      helperText: '每个标签最多4个字，标签最多3个',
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
                          color: COLOR.color_F0F0F0,
                        ),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: COLOR.color_F0F0F0),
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
