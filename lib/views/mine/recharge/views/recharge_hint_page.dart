import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generate/app_image_path.dart';

class RechargeHintPage extends StatelessWidget {
  const RechargeHintPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildContentView(context),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Container(
        padding: EdgeInsets.all(20.w),
        child: Image.asset(
          AppImagePath.images_icons_base_ic_back_white,
          width: 9.w,
          height: 16.w,
        ),
      ).onOpaqueTap(() {
        onBackClick(context);
      }),
      title: Text("充值流程提示",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#fff"),
            fontSize: 17.sp,
            fontWeight: FontWeight.w500,
          )),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(
          height: 0.5,
          color: COLOR.hexColor("#393549"),
        ),
      ),
    );
  }

  Widget _buildContentView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SizedBox(height: 80.w),
        Image.asset(
          'assets/mine/icon_recharge_hint.png',
          width: 150.w,
          height: 150.w,
        ),
        SizedBox(height: 10.w),
        Text(
          '支付确认中...',
          style: TextStyle(
            color: COLOR.hexColor("#B3FFFFFF"),
            fontSize: 22.sp,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 45.w),
        Text(
          '温馨提示',
          style: TextStyle(
            color: COLOR.hexColor("#80FFFFFF"),
            fontSize: 18.sp,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10.w),
        Text(
          '支付后,若30分钟后未到账，请点选【讯息】\n联络线上客服，传送支付截图凭证为您处理',
          style: TextStyle(
            color: COLOR.hexColor("#80FFFFFF"),
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }
}
