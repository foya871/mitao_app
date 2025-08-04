import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../assets/styles.dart';
import '../../../components/easy_toast.dart';
import '../../user_service.dart';
import '../../../utils/color.dart';
import '../share/controllers/share_page_controller.dart';

class InviteCodePage extends StatelessWidget {
  const InviteCodePage({super.key});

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
        title: Text("邀请码",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor('#333333'),
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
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
      body: const InviteCodeChild(),
    );
  }
}

class InviteCodeChild extends StatefulWidget {
  const InviteCodeChild({super.key});

  @override
  State<StatefulWidget> createState() => InviteCodeChildState();
}

class InviteCodeChildState extends State<InviteCodeChild> {
  TextEditingController contentController = TextEditingController();
  final service = Get.find<UserService>();

  final controller = Get.find<SharePageController>();

  void onSaveClick() {
    if (contentController.text.isEmpty) {
      EasyToast.show('请填写上级邀请码');
      return;
    }

    controller.postInviteCode(contentController.text);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.w),
          padding: EdgeInsets.only(left: 10.w, right: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(padding: EdgeInsets.only(top: 36.w)),
                  Text(
                    "我的邀请码：",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: COLOR.hexColor('#999999'),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 7.w)),
                  Text(
                    "${service.user.inviteCode}",
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: COLOR.hexColor('#333333'),
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 7.w)),
                  QrImageView(
                    padding: EdgeInsets.all(1.w),
                    data: '${controller.url.value}',
                    size: 135,
                    backgroundColor: Colors.white,
                  ),
                  Padding(padding: EdgeInsets.only(top: 24.w)),
                  Container(
                    height: 40.w,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: COLOR.hexColor('#F5F5F5'),
                    ),
                    alignment: Alignment.center,
                    child: TextField(
                      controller: contentController,
                      focusNode: controller.node,
                      onEditingComplete: () {
                        controller.node.unfocus();
                      },
                      style: TextStyle(
                        color: COLOR.hexColor('#333333'),
                        fontSize: 15.sp,
                      ),
                      decoration: InputDecoration(
                        isCollapsed: true,
                        hintText: '请填写上级邀请码',
                        hintStyle: TextStyle(
                          color: COLOR.hexColor('#999999'),
                          fontSize: 15.sp,
                        ),
                        helperStyle: TextStyle(
                          color: COLOR.hexColor('#999999'),
                          fontSize: 13.sp,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ).onTap(() {
                    FocusManager.instance.primaryFocus?.unfocus();
                  }),
                ],
              ),
              Padding(padding: EdgeInsets.only(top: 28.w)),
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
                        "确认绑定",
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
          )),
    );
  }
}
