import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../assets/styles.dart';
import '../../../../components/easy_toast.dart';
import '../../../../utils/color.dart';
import 'controller/edit_userinfo_controller.dart';

class ExchangeVipPage extends StatelessWidget {
  const ExchangeVipPage({super.key});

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
        title: Text("兑换会员",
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
      body: const ExchangeVipCodeChild(),
    );
  }
}

class ExchangeVipCodeChild extends StatefulWidget {
  const ExchangeVipCodeChild({super.key});

  @override
  State<StatefulWidget> createState() => ExchangeVipCodeChildState();
}

class ExchangeVipCodeChildState extends State<ExchangeVipCodeChild> {
  TextEditingController contentController = TextEditingController();

  final controller = Get.find<EditUserInfoController>();

  void onSaveClick() {
    if (contentController.text.isEmpty) {
      EasyToast.show('请输入兑换码');
      return;
    }
    controller.postExchangeVip(contentController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.w),
        padding: EdgeInsets.only(left: 10.w, right: 10.w),
        height: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 40.w,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: COLOR.hexColor('#F5F5F5'),
                    ),
                    alignment: Alignment.center,
                    child: TextField(
                      focusNode: controller.node,
                      controller: contentController,
                      textAlignVertical: TextAlignVertical.center,
                      onEditingComplete: () {
                        controller.node.unfocus();
                      },
                      style: TextStyle(
                        color: COLOR.hexColor('#333333'),
                        fontSize: 15.sp,
                        textBaseline: TextBaseline.alphabetic,
                      ),
                      decoration: InputDecoration(
                        isCollapsed: true,
                        hintText: '请输入兑换码',
                        hintStyle: TextStyle(
                          color: COLOR.hexColor('#999999'),
                          fontSize: 15.sp,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 50.w)),
                  Text(
                    "兑换规则：",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: COLOR.hexColor('#333333'),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 7.w)),
                  Text(
                    "1.每张兑换码仅限使用一次",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: COLOR.hexColor('#9B9B9B'),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 7.w)),
                  Text(
                    "2.切勿频繁尝试兑换，如频繁验证系统将限制兑换",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: COLOR.hexColor('#9B9B9B'),
                      fontWeight: FontWeight.w600,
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
                      "确认兑换",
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
