/*
 * @Author: wangdazhuang
 * @Date: 2024-10-14 14:06:56
 * @LastEditTime: 2024-12-02 11:44:02
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/community/views/add_lite_videos.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/controllers/add_lite_video_controller.dart';
import 'package:mitao_app/views/community/views/debouncer.dart';

import '../../../components/image_picker/easy_image_picker.dart';
import '../../../generate/app_image_path.dart';
import '../../../routes/routes.dart';

class AddLiteVideos extends StatelessWidget {
   AddLiteVideos({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('发布抖阴小视频'));

  _buildTitle(String title, {bool requireddd = true, String? subtitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: kTextStyle(COLOR.color_333333, fontsize: 16.w),
        ),
        SizedBox(width: 2.w),
        requireddd == true
            ? Text("*",
                style: kTextStyle(COLOR.hexColor("#FF0000"), fontsize: 16.w))
            : const SizedBox.shrink(),
        subtitle == null
            ? const SizedBox.shrink()
            : Text(subtitle,
                style: kTextStyle(COLOR.color_999999, fontsize: 12.w))
      ],
    );
  }

  _buildTitleTxtInput(AddLiteVideoController _) {
    return Container(
      height: 36.w,
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.hexColor("#F5F5F5"),
        borderRadius: BorderRadius.circular(4.w),
      ),
      child: TextField(
        focusNode: _.node,
        controller: _.controller,
        textAlignVertical: TextAlignVertical.center,
        textInputAction: TextInputAction.done,
        onEditingComplete: () {
          _.node.unfocus();
        },
        cursorColor: COLOR.color_999999,
        decoration: InputDecoration(
          hintText: '好的标题可提升视频点击率',
          hintStyle: kTextStyle(COLOR.color_999999, fontsize: 14.w),
          contentPadding: EdgeInsets.only(bottom: 16.w),
          border: null,
          labelStyle: kTextStyle(Colors.black, fontsize: 15.w),
          enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
          focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
        ),
      ).marginOnly(left: 15.w),
    );
  }

  _buildPriceTxtInput(AddLiteVideoController _) {
    return Container(
      height: 36.w,
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.hexColor("#F5F5F5"),
        borderRadius: BorderRadius.circular(4.w),
      ),
      child: TextField(
        focusNode: _.priceNode,
        controller: _.priceController,
        textAlignVertical: TextAlignVertical.center,
        textInputAction: TextInputAction.done,
        keyboardType: TextInputType.number,
        onEditingComplete: () {
          _.priceNode.unfocus();
        },
        cursorColor: COLOR.color_999999,
        decoration: InputDecoration(
          hintText: '请设置视频价格0～10金币，不设置则免费',
          hintStyle: kTextStyle(COLOR.color_999999, fontsize: 14.w),
          contentPadding: EdgeInsets.only(bottom: 16.w),
          border: null,
          labelStyle: kTextStyle(Colors.black, fontsize: 15.w),
          enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
          focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
        ),
      ).marginOnly(left: 15.w),
    );
  }

  _buildAddVideo(AddLiteVideoController _) {
    final hasLocalVideo = _.localFilePath.isNotEmpty;
    return Container(
      width: 115.w,
      height: 115.w,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.w)),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppImagePath.community_add_v_i,
              fit: BoxFit.cover,
            ),
          ),
          hasLocalVideo
              ? Positioned.fill(
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: Colors.black,
                  ),
                )
              : const SizedBox.shrink(),
          hasLocalVideo
              ? const Positioned.fill(
                  child:
                      SizedBox(width: double.infinity, height: double.infinity))
              : const SizedBox.shrink(),
        ],
      ).onTap(() {
        if (_.controller.text.isEmpty) {
          SmartDialog.showToast("请先填写视频标题!", alignment: Alignment.center);
          return;
        }
        //选择视频
        _pickSingleVideo();
      }),
    );
  }

  Future<void> _pickImage(int index) async {
    final imageFile = index == 2
        ? await EasyImagePicker.pickSingleImageGrantCamera()
        : await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      final controller = Get.find<AddLiteVideoController>();
      controller.uploadCover(bytes);
    }
  }

  Future _pickSingleVideo() async {
    final vc = Get.find<AddLiteVideoController>();
    vc.updateLocalVideo("");
    final video = await EasyImagePicker.pickSingleVideoGrant();
    final bytes = await video?.bytes;
    if (bytes != null) {
      //选择到了视频
      vc.updateLocalVideo(video!.path);
      final _ = Get.find<AddLiteVideoController>();
      _.resizeVideoData(bytes, vc.controller.text, videoName: video.name);
    }
  }

  _buildAddCover(AddLiteVideoController controller) {
    return Container(
      width: 115.w,
      height: 115.w,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.w)),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppImagePath.community_add_v_i,
              fit: BoxFit.cover,
            ),
          ),
          controller.cover.isEmpty
              ? const SizedBox.shrink()
              : Positioned.fill(
                  child: ImageView(
                    src: controller.cover,
                    fit: BoxFit.cover,
                  ),
                ),
        ],
      ).onTap(() {
        //选择封面
        if (kIsWeb) {
          _pickImage(3);
          return;
        }
        _pickImage(1);
      }),
    );
  }

  final debouncer = Debouncer(milliseconds: 1000);

  _buildBottom(AddLiteVideoController _) {
    return Positioned(
        left: 16.w,
        right: 16.w,
        bottom: 20.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  _.agree ? Icons.check_circle : Icons.check_circle_outline,
                  color: _.agree
                      ? COLOR.hexColor("#F52443")
                      : COLOR.hexColor("#666"),
                  size: 15.w,
                ).onTap(() {
                  _.agree = !_.agree;
                  _.update();
                }),
                SizedBox(width: 3.w),
                Text(
                  " 已阅读并同意上传须知",
                  style: kTextStyle(COLOR.color_666666, fontsize: 12.w),
                ).onTap(() {
                  Get.toNamed(Routes.addliteVideoRule);
                })
              ],
            ),
            SizedBox(height: 12.w),
            Container(
              height: 40.w,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: COLOR.hexColor("#F52443"),
                  borderRadius: BorderRadius.circular(20.w)),
              child: Text(
                "发布",
                style: kTextStyle(Colors.white, fontsize: 16.w),
              ),
            ).onTap(() {
              debouncer.run(() {
                _.addVideo();
              });
            })
          ],
        ).marginBottom(30.w));
  }

  _buildCheckTags(AddLiteVideoController _) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 12.w),
        Image.asset(
          AppImagePath.community_xzbq,
          width: 82.w,
          height: 31.w,
          fit: BoxFit.cover,
        ).onTap(() {
          Get.toNamed(Routes.choosetags);
        }),
        SizedBox(height: 12.w),
        Wrap(
          spacing: 10.w,
          runSpacing: 12.w,
          alignment: WrapAlignment.start,
          children: _.selectedTags.map((value) {
            return Container(
              height: 31.w,
              width: 84.5.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: COLOR.hexColor("#FFE5E5"),
                  borderRadius: BorderRadius.circular(15.5.w)),
              child: Text(
                "#${value.tagsTitle}",
                style: kTextStyle(
                  COLOR.hexColor("#FF4340"),
                  fontsize: 12.w,
                ),
              ),
            );
          }).toList(),
        )
      ],
    ).paddingBottom(150.w);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(),
        body: GetBuilder<AddLiteVideoController>(
          builder: (_) {
            return Stack(
              children: [
                Positioned.fill(
                    child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitle('标题'),
                      SizedBox(height: 12.w),
                      _buildTitleTxtInput(_),
                      SizedBox(height: 20.w),
                      _buildTitle("设置金额（单位：金币）", requireddd: false),
                      SizedBox(height: 12.w),
                      _buildPriceTxtInput(_),
                      SizedBox(height: 20.w),
                      _buildTitle('添加视频', subtitle: "（视频最小为1M，时长最短1分钟）"),
                      SizedBox(height: 12.w),
                      _buildAddVideo(_),
                      SizedBox(height: 20.w),
                      _buildTitle('添加封面', subtitle: "（视频封面为竖版）"),
                      SizedBox(height: 12.w),
                      _buildAddCover(_),
                      SizedBox(height: 20.w),
                      _buildCheckTags(_),
                    ],
                  )
                      .marginSymmetric(horizontal: 16.w, vertical: 15.w)
                      .onOpaqueTap(() {
                    FocusManager.instance.primaryFocus?.unfocus();
                  }),
                )),
                _buildBottom(_),
              ],
            );
          },
        ));
  }
}
