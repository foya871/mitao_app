import 'package:mitao_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/share/views/share_item_pic_page.dart';

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/mine/img_share_exclusive_bg.jpg',
            width: double.maxFinite,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter),
        Scaffold(
          backgroundColor: Colors.transparent,
          // appBar: _buildAppBar(context),
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.only(top: 20.w),
              // width: double.maxFinite,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopView(context),
                  // _buildContentView(context)
                  ShareItemPicPage(),
                  _buildBottomView(context),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildTopView(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(top: 0.w, left: 10.w, right: 10.w),
            child: Image.asset('assets/mine/img_share_exclusive_top.png',
                width: double.maxFinite,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter),
          ),
          IconButton(
            iconSize: 25.w,
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
            onPressed: () => onBackClick(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomView(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20.w, left: 16.w, right: 16.w, bottom: 20.w),
      child: Image.asset('assets/mine/img_share_exclusive_bottom.png',
          width: double.maxFinite,
          height: 259.w,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      leading: IconButton(
        iconSize: 20.w,
        icon: const Icon(
          Icons.arrow_back_ios,
          color: Colors.white,
        ),
        onPressed: () => onBackClick(context),
      ),
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  void onShareRecordClick(BuildContext context) {
    Get.toNamed(Routes.shareRecord);
  }
}
