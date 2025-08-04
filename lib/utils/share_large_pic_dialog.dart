import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import '../components/copy_paste_view.dart';
import '../components/easy_toast.dart';
import '../components/save_screen/save_screen.dart';
import '../generate/app_image_path.dart';
import '../views/user_service.dart';
import '../views/mine/share/controllers/share_page_controller.dart';
import 'color.dart';

void shareLargePicDialog(
    BuildContext context, SharePageController shareController) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return LoadingDialog(shareController);
      });
}

void closeSaveAccountDialog(BuildContext context) {
  Navigator.pop(context);
}

class LoadingDialog extends Dialog {
  final SharePageController controller;

  const LoadingDialog(this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    ScreenshotController screenshotController = ScreenshotController();
    final service = Get.find<UserService>();

    void onCLick() {
      SaveScreen.onCaptureClick(context, screenshotController);
    }

    return Material(
      //创建透明层
      type: MaterialType.transparency, //透明类型
      child: Center(
        //保证控件居中效果
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(right: 30.w, bottom: 5.w),
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: () => closeSaveAccountDialog(context),
                child: Image.asset(AppImagePath.mine_img_share_dialog_close,
                    width: 32.w, height: 32.w),
              ),
            ),
            Screenshot(
              controller: screenshotController,
              child: SizedBox(
                height: 390.w,
                child: CarouselSlider.builder(
                  itemCount: controller.imgList.length,
                  itemBuilder: (context, index, pageViewIndex) {
                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                          child: Image.asset(controller.imgList[index],
                              alignment: Alignment.topCenter),
                        ),
                        Visibility(
                          visible: index == 0,
                          child: Positioned(
                            bottom: 5.0,
                            left: 2.0,
                            child: Container(
                              width: 280.w,
                              margin: EdgeInsets.only(left: 5.w),
                              child: Flex(
                                direction: Axis.horizontal,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          '我的邀请码: ${service.user.inviteCode}',
                                          style: TextStyle(
                                              color: COLOR.hexColor('#ffffff'),
                                              fontSize: 14.w,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        SizedBox(height: 4.w),
                                        Text(
                                          '若扫码无法打开，请在浏览器手动输入\n下方地址，即可访问产品',
                                          style: TextStyle(
                                              color: COLOR.hexColor('#ffffff'),
                                              fontSize: 11.w,
                                              fontWeight: FontWeight.w400),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(top: 2.w),
                                          child: Text(
                                            '${controller.getMainDomainFromUrl()}',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 13.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        '请用浏览器扫码打开',
                                        style: TextStyle(
                                            color: COLOR.hexColor('#ffffff'),
                                            fontSize: 6.w,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      QrImageView(
                                        padding: EdgeInsets.all(1.w),
                                        data: '${controller.url.value}',
                                        size: 70,
                                        backgroundColor: Colors.white,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: index == 1,
                          child: Align(
                            alignment: Alignment.center,
                            child: QrImageView(
                              padding: EdgeInsets.all(1.w),
                              data: '${controller.url.value}',
                              size: 130,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),
                        Visibility(
                          visible: index == 2,
                          child: Positioned(
                            bottom: 5.0,
                            left: 2.0,
                            child: Container(
                              margin: EdgeInsets.only(left: 5.w),
                              child: Flex(
                                direction: Axis.horizontal,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      QrImageView(
                                        padding: EdgeInsets.all(1.w),
                                        data: '${controller.url.value}',
                                        size: 70,
                                        backgroundColor: Colors.white,
                                      ),
                                    ],
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(left: 10.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          '若扫码无法打开，请在浏览器手动\n输入下方地址，即可访问产品',
                                          style: TextStyle(
                                              color: COLOR.hexColor('#ffffff'),
                                              fontSize: 12.w,
                                              fontWeight: FontWeight.w400),
                                        ),
                                        Text(
                                          '${controller.getMainDomainFromUrl()}',
                                          style: TextStyle(
                                              color: COLOR.hexColor('#ffffff'),
                                              fontSize: 14.w,
                                              fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: index == 3,
                          child: Positioned(
                            bottom: 2.0,
                            left: 2.0,
                            child: Container(
                              margin: EdgeInsets.only(left: 5.w),
                              child: Container(
                                width: 280.w,
                                child: Flex(
                                  direction: Axis.horizontal,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          '我的邀请码: ${service.user.inviteCode}',
                                          style: TextStyle(
                                              color: COLOR.hexColor('#000000'),
                                              fontSize: 14.w,
                                              fontWeight: FontWeight.w400),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(top: 4.w),
                                          child: Text(
                                            '若扫码无法打开，请在浏览器手动输入\n下方地址，即可访问产品',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 11.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(top: 2.w),
                                          child: Text(
                                            '${controller.getMainDomainFromUrl()}',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 13.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ),
                                      ],
                                    )),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          '请用浏览器扫码打开',
                                          style: TextStyle(
                                              color: COLOR.hexColor('#ffffff'),
                                              fontSize: 6.w,
                                              fontWeight: FontWeight.w400),
                                        ),
                                        QrImageView(
                                          padding: EdgeInsets.all(1.w),
                                          data: '${controller.url.value}',
                                          size: 70,
                                          backgroundColor: Colors.white,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  options: CarouselOptions(
                      height: double.infinity,
                      aspectRatio: 1.0,
                      enlargeCenterPage: true,
                      viewportFraction: 0.8,
                      onPageChanged: (index, reason) {}),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(top: 10.w),
              child: Flex(
                direction: Axis.horizontal,
                children: [
                  SizedBox(width: 20.w),
                  Expanded(
                    flex: 1,
                    child: Container(
                      constraints: BoxConstraints(
                        minWidth: double.infinity,
                        minHeight: 36.w,
                      ),
                      child: Image.asset(
                              AppImagePath.mine_icon_share_save_image,
                              fit: BoxFit.cover,
                              filterQuality: FilterQuality.low)
                          .onOpaqueTap(() {
                        SaveScreen.onCaptureClick(
                            context, screenshotController);
                      }),
                    ),
                  ),
                  SizedBox(width: 20.w),
                  Expanded(
                    flex: 1,
                    child: Container(
                      constraints: BoxConstraints(
                        minWidth: double.infinity,
                        minHeight: 36.w,
                      ),
                      child: Image.asset(AppImagePath.mine_icon_share_copy_link,
                              fit: BoxFit.cover,
                              filterQuality: FilterQuality.low)
                          .onOpaqueTap(() {
                        CopyPasteView.copy(controller.url.value);
                      }),
                    ),
                  ),
                  SizedBox(width: 20.w),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
