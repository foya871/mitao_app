import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/app_bar/app_bar_view.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/logger.dart';

import '../../../assets/assets.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import 'edite_user_info_controller.dart';


class EditeUserInfoPage extends StatelessWidget {
  EditeUserInfoPage({super.key});

  final EditeUserInfoController controller = Get.put(EditeUserInfoController());

  void showCityDioLog() {
    if (controller.userService.city.listRegion?.isEmpty ?? true) {
      EasyToast.show('城市数据获取失败');
      controller.userService.getCity();
      return;
    }

    Get.bottomSheet(_buildCityPicker());
  }

  Widget _buildCityPicker() {
    return Container(
      height: 58.w + 320.w + MediaQuery.of(Get.context!).padding.bottom,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.w)),
      ),
      child: Column(
        children: [
          _buildCityPickerHeader(),
          Divider(height: 1.w, color: COLOR.color_F0F0F0),
          _buildCityPickerContent(),
        ],
      ),
    );
  }

  Widget _buildCityPickerHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      height: 57.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: '取消',
            fontSize: 14.w,
            color: COLOR.color_999999,
          ).onOpaqueTap(() => Get.back()),
          TextView(
            text: '选中城市',
            fontSize: 16.w,
            color: COLOR.color_333333,
          ),
          TextView(
            text: '确定',
            fontSize: 14.w,
            color: COLOR.color_FF4340,
          ).onOpaqueTap(() {
            controller.onSelectCity(
              controller.userService.city.listRegion![controller.selectedCityIndex],
            );
            Get.back();
          }),
        ],
      ),
    );
  }

  Widget _buildCityPickerContent() {
    return SizedBox(
      height: 320.w,
      width: double.infinity,
      child: CupertinoPicker(
        scrollController: FixedExtentScrollController(
          initialItem: controller.selectedCityIndex,
        ),
        itemExtent: 43.w,
        onSelectedItemChanged: (value) => controller.selectedCityIndex = value,
        children: controller.userService.city.listRegion!.map((e) {
          return Container(
            height: 43.w,
            width: double.infinity,
            color: Colors.white,
            child: Center(
              child: TextView(
                text: e.name!,
                fontSize: 18.w,
                color: COLOR.color_333333,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: GetBuilder<EditeUserInfoController>(
        init: controller,
        builder: (controller) => _buildBody(),
      ),
    );
  }

  AppBarView _buildAppBar() {
    return AppBarView(
      titleText: '编辑个人资料',
      isShowBottomLine: true,
      actions: [
        TextView(
          text: '保存',
          fontSize: 14.w,
          color: COLOR.color_333333,
        ).marginRight(22.w).onOpaqueTap(() => controller.onSave()),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeader(),
          SizedBox(height: 32.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Column(
              children: [
                _buildName(),
                SizedBox(height: 7.w),
                _buildDivider(),
                SizedBox(height: 17.w),
                _buildGender(),
                SizedBox(height: 17.w),
                _buildDivider(),
                SizedBox(height: 7.w),
                _buildAge(),
                SizedBox(height: 7.w),
                _buildDivider(),
                SizedBox(height: 7.w),
                _buildTag(),
                SizedBox(height: 7.w),
                _buildDivider(),
                SizedBox(height: 17.w),
                _buildCity(),
                SizedBox(height: 35.w),
                _buildIntroduction(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntroduction() {
    return Row(
      children: [
        SizedBox(
          width: 72.w,
          child: TextView(
            text: '简介',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              color: COLOR.color_F5F5F5,
            ),
            child: TextField(
              controller: controller.introductionController,
              maxLines: 2,
              maxLength: 30,
              focusNode: controller.introductionFocusNode,
              style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
              decoration: InputDecoration(
                hintText: '请输入简介',
                counterStyle: TextStyle(
                  fontSize: 10.w,
                  color: COLOR.color_7E7E7E,
                ),
                hintStyle: TextStyle(fontSize: 14.w, color: COLOR.color_999999),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
              onTapOutside: (_) {
                logger.d('onTapOutside');
                controller.introductionFocusNode.unfocus();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCity() {
    return Row(
      children: [
        SizedBox(
          width: 72.w,
          child: TextView(
            text: '城市',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ),
        ),
        Expanded(
          child: TextView(
            text: controller.cityName.isEmpty ? '选择城市' : controller.cityName.value,
            fontSize: 14.w,
            color: controller.cityName.isEmpty ? COLOR.color_999999 : COLOR.color_333333,
          ),
        ),
        Image.asset(Assets.grey_arrow, width: 17.w, height: 17.w),
      ],
    ).onOpaqueTap(() => showCityDioLog());
  }

  Widget _buildDivider() {
    return Padding(
      padding: EdgeInsets.only(left: 72.w),
      child: Divider(height: 1.w, color: COLOR.color_F0F0F0),
    );
  }

  Widget _buildTag() {
    return SizedBox(
      height: 41.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 72.w,
            child: TextView(
              text: '标签',
              fontSize: 14.w,
              color: COLOR.color_333333,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: '交友、线下等，多个标签用空格分开',
                  fontSize: 14.w,
                  color: COLOR.color_999999,
                ),
                TextView(
                  text: controller.tagList.isNotEmpty
                      ? controller.tagList.join(" ")
                      : '每个标签最多4个字，标签最多3个',
                  fontSize: 14.w,
                  color: controller.tagList.isNotEmpty
                      ? COLOR.color_333333
                      : COLOR.color_C2C2C2,
                ),
              ],
            ),
          ),
          Image.asset(Assets.grey_arrow, width: 17.w, height: 17.w),
        ],
      ),
    ).onOpaqueTap(() => Get.toNamed(Routes.editusername));
  }

  Widget _buildName() {
    return Row(
      children: [
        SizedBox(
          width: 72.w,
          child: TextView(
            text: '用户名',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ),
        ),
        Expanded(
          child: TextField(
            focusNode: controller.usernameFocusNode,
            controller: controller.usernameController,
            maxLength: 20,
            decoration: InputDecoration(
              hintText: '请输入用户名',
              hintStyle: TextStyle(fontSize: 14.w, color: COLOR.color_999999),
              border: InputBorder.none,
              counterText: '',
            ),
            onTapOutside: (_) => controller.usernameFocusNode.unfocus(),
          ),
        ),
      ],
    );
  }

  Widget _buildAge() {
    return Row(
      children: [
        SizedBox(
          width: 72.w,
          child: TextView(
            text: '年龄',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ),
        ),
        Expanded(
          child: TextField(
            focusNode: controller.ageFocusNode,
            controller: controller.ageController,
            decoration: InputDecoration(
              hintText: '请输入年龄',
              hintStyle: TextStyle(fontSize: 14.w, color: COLOR.color_999999),
              border: InputBorder.none,
            ),
            onTapOutside: (_) => controller.ageFocusNode.unfocus(),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 200.w,
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(height: 15.w),
          TextView(
            text: '编辑个人资料提升异性缘哦..',
            fontSize: 14.w,
            color: COLOR.color_999999,
          ),
          SizedBox(height: 14.w),
          ImageView(
            src: controller.avatarPath.value,
            width: 93.w,
            height: 93.w,
            borderRadius: BorderRadius.circular(46.5.w),
            defaultPlace: Assets.avatarplaceholer,
          ).onOpaqueTap(() => controller.onChangeAvatar()),
          SizedBox(height: 5.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text: '修改头像',
                fontSize: 14.w,
                color: COLOR.color_F52443,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(width: 4.w),
              Image.asset(
                Assets.red_arrow,
                width: 17.w,
                height: 17.w,
              ),
            ],
          ).onOpaqueTap(() => controller.onChangeAvatar()),
        ],
      ),
    );
  }

  Widget _buildGender() {
    return Row(
      children: [
        SizedBox(
          width: 72.w,
          child: TextView(
            text: '性别',
            fontSize: 14.w,
            color: COLOR.color_333333,
          ),
        ),
        _buildGenderItem(controller.gender.value == 2, '男', 2),
        _buildGenderItem(controller.gender.value == 1, '女', 1),
        _buildGenderItem(controller.gender.value == 3, '保密', 3),
      ],
    );
  }

  Widget _buildGenderItem(bool isSelected, String gender, int value) {
    return Row(
      children: [
        Image.asset(
          isSelected ? Assets.gender_select : Assets.gender_unselect,
          width: 20.w,
          height: 20.w,
        ),
        SizedBox(width: 7.5.w),
        TextView(
          text: gender,
          fontSize: 14.w,
          color: COLOR.color_FF4340,
        ).marginRight(35.w),
      ],
    ).onOpaqueTap(() => controller.onGenderTap(value));
  }
}
