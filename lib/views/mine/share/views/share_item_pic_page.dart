import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/share_large_pic_dialog.dart';
import 'package:mitao_app/views/mine/share/controllers/share_page_controller.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../components/copy_paste_view.dart';
import '../../../../components/save_screen/save_screen.dart';
import '../../../user_service.dart';
import '../../../../utils/color.dart';

class ShareItemPicPage extends StatelessWidget {
  final ScreenshotController screenshotController = ScreenshotController();
  final service = Get.find<UserService>();

  ShareItemPicPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SharePageController>(
        init: SharePageController(),
        builder: (controller) {
          return Container(
            margin: EdgeInsets.only(top: 10.w),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Screenshot(
                  controller: screenshotController,
                  child: SizedBox(
                    height: 324.w,
                    child: CarouselSlider.builder(
                      itemCount: controller.imgList.length,
                      itemBuilder: (context, index, pageViewIndex) {
                        return Stack(
                          children: [
                            InkWell(
                              onTap: () =>
                                  shareLargePicDialog(context, controller),
                              child: ClipRRect(
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(5.0)),
                                child: Image.asset(controller.imgList[index],
                                    alignment: Alignment.topCenter),
                              ),
                            ),
                            Visibility(
                              visible: index == 0,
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            '我的邀请码: ${service.user.inviteCode}',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 11.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          SizedBox(height: 2.w),
                                          Text(
                                            '若扫码无法打开，请在浏览器手动输入\n下方地址，即可访问产品',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 10.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          SizedBox(width: 10.w),
                                          Text(
                                            '${controller.getMainDomainFromUrl()}',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 10.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            '请用浏览器扫码打开',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 6.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          Obx(() => QrImageView(
                                                padding: EdgeInsets.all(1.w),
                                                data: controller.url.value,
                                                size: 50,
                                                backgroundColor: Colors.white,
                                              )),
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
                                child: Obx(() => QrImageView(
                                      padding: EdgeInsets.all(5.w),
                                      data: controller.url.value,
                                      size: 110,
                                      backgroundColor: Colors.white,
                                    )),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Obx(() => QrImageView(
                                                padding: EdgeInsets.all(1.w),
                                                data: controller.url.value,
                                                size: 50,
                                                backgroundColor: Colors.white,
                                              )),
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
                                                  color:
                                                      COLOR.hexColor('#ffffff'),
                                                  fontSize: 10.w,
                                                  fontWeight: FontWeight.w400),
                                            ),
                                            Text(
                                              '${controller.getMainDomainFromUrl()}',
                                              style: TextStyle(
                                                  color:
                                                      COLOR.hexColor('#ffffff'),
                                                  fontSize: 10.w,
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            '我的邀请码: ${service.user.inviteCode}',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#000000'),
                                                fontSize: 11.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          SizedBox(height: 2.w),
                                          Text(
                                            '若扫码无法打开，请在浏览器手动输入\n下方地址，即可访问产品',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 10.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          SizedBox(width: 10.w),
                                          Text(
                                            '${controller.getMainDomainFromUrl()}',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 10.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            '请用浏览器扫码打开',
                                            style: TextStyle(
                                                color:
                                                    COLOR.hexColor('#ffffff'),
                                                fontSize: 6.w,
                                                fontWeight: FontWeight.w400),
                                          ),
                                          Obx(() => QrImageView(
                                                padding: EdgeInsets.all(1.w),
                                                data: controller.url.value,
                                                size: 50,
                                                backgroundColor: Colors.white,
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              child: Image.asset(
                                  'assets/mine/img_share_page_large.png',
                                  width: 62.w,
                                  height: 24.w),
                            ),
                          ],
                        );
                      },
                      options: CarouselOptions(
                          height: double.infinity,
                          aspectRatio: 2.0,
                          enlargeCenterPage: true,
                          viewportFraction: 0.6,
                          onPageChanged: (index, reason) {}),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 10.w),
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
                                  'assets/mine/icon_share_save_image.png',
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
                          child: Image.asset(
                                  'assets/mine/icon_share_copy_link.png',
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
          );
        });
  }
}
