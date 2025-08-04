import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/common_permission_alert.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/user_service.dart';

import '../../assets/styles.dart';
import 'controller.dart';

class PortrayPlayPage extends StatefulWidget {
  const PortrayPlayPage({
    super.key,
  });

  @override
  State<PortrayPlayPage> createState() => _PortrayPlayPageState();
}

class _PortrayPlayPageState extends State<PortrayPlayPage> {
  final PicturePlayController controller = Get.put(PicturePlayController());
  final userInfoControll = Get.find<UserService>();

  final PageController pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    controller.initDetail();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<PicturePlayController>(
          init: controller,
          builder: (controller) {
            final imgList = controller.detail.imgList;
            return Stack(
              children: [
                PageView.builder(
                  controller: pageController,
                  itemCount: userInfoControll.isVIP ? imgList?.length ?? 0 : 3,
                  onPageChanged: (int page) {
                    setState(() {
                      _currentPage = page;
                    });
                    if (userInfoControll.isVIP == true) {
                      return;
                    }
                    if (page == 2) {
                      permission_alert(Get.context!,
                          title: '您还不是会员',
                          desc: '只能查看前两张哦~',
                          oktitle: '开通会员', okAction: () {
                        Get.toNamed(Routes.vip);
                      });
                    }
                  },
                  itemBuilder: (context, index) {
                    return ImageView(
                      src: imgList?[index] ?? '',
                      fit: BoxFit.contain,
                    );
                  },
                ),
                Positioned(
                  bottom: 24.h,
                  left: 0, // 将 left 设置为 0
                  right: 0, // 将 right 设置为 0
                  child: Center(
                    // 使用 Center 小部件来居中
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.w),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(0, 0, 0, .5),
                        borderRadius: Styles.borderRadius.m,
                      ),
                      child: Text(
                        '${_currentPage + 1}/${imgList?.length}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 58.w,
                  left: 14.w,
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Image.asset(
                      'assets/images/ic_back.png',
                      width: 24.w,
                      height: 24.w,
                    ),
                  ),
                ),
              ],
            );
          }),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
