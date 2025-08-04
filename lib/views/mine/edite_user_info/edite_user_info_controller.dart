import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/image_picker/easy_image_picker.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/city_model.dart';
import 'package:mitao_app/model/image_upload_resp_model.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/loading_dialog.dart';
import 'package:mitao_app/utils/logger.dart';

import '../../../components/common_permission_alert.dart';
import '../../../routes/routes.dart';

class EditeUserInfoController extends GetxController {
  final userService = Get.find<UserService>();
  final usernameController = TextEditingController();
  RxInt gender = 1.obs;
  final ageController = TextEditingController();
  final introductionController = TextEditingController();
  final FocusNode introductionFocusNode = FocusNode();
  final FocusNode usernameFocusNode = FocusNode();
  final FocusNode ageFocusNode = FocusNode();
  int selectedCityIndex = 5;
  RxList tagList = [].obs;
  RxString avatarPath = ''.obs;
  RxString cityName = ''.obs;
  String cityCode = '';
  String avatarUrl = '';

  @override
  void onInit() {
    super.onInit();
    usernameController.text = userService.user.nickName ?? '吃瓜游客';
    avatarPath.value = userService.user.logo!;
    ageController.text =
        userService.user.age! > 0 ? userService.user.age.toString() : '';
    userService.getCity();
    gender.value = userService.user.gender ?? 3;
    if (userService.user.label!.isNotEmpty) {
      tagList.value = userService.user.label!.split(",");
    }
    introductionController.text = userService.user.personSign ?? '';
    if (userService.user.cityName!.isNotEmpty) {
      cityName.value = userService.user.cityName!;
    }

    // 设置年龄输入限制
    ageController.addListener(() {
      final text = ageController.text;
      if (text.isNotEmpty) {
        final filtered = text.replaceAll(RegExp(r'[^0-9]'), '');
        if (filtered != text) {
          ageController.value = TextEditingValue(
            text: filtered,
            selection: TextSelection.collapsed(offset: filtered.length),
          );
        }
        if (filtered.length > 3) {
          ageController.value = TextEditingValue(
            text: filtered.substring(0, 3),
            selection: const TextSelection.collapsed(offset: 3),
          );
        }
      }
    });
  }

  onGenderTap(int value) {
    gender.value = value;
    update();
  }

  onSelectCity(CityModel city) {
    cityName.value = city.name!;
    cityCode = city.code!;
    update();
  }

  onSaveTags(List<String> tags) {
    tagList.value = tags;
    update();
  }

  onChangeAvatar() async {
    final imageFile = await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      postUploadImg(bytes);
    }
  }

  Future postUploadImg(Uint8List bytes) async {
    showCustomDialog(Get.context!, "正在上传中,请稍候..");
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      if (resp != null) {
        final result = resp.fileName;
        avatarPath.value = result ?? "";
        avatarUrl = avatarPath.value;
        update();
      }
      EasyToast.show('上传成功');
    } catch (_) {
      EasyToast.show('上传失败');
    }
    closeDialog(Get.context!);
  }

  onSave() async {
    if (userService.isVIP) {
      permission_alert(Get.context!, desc: "您还不是会员,会员才可以修改！", oktitle: "去开通",
          okAction: () {
        Get.toNamed(Routes.vip);
      });
      return;
    }
    if (usernameController.text.isEmpty) {
      EasyToast.show('请输入昵称');
      return;
    }
    if (ageController.text.isEmpty) {
      EasyToast.show('请输入年龄');
      return;
    }
    SmartDialog.showLoading(msg: '操作中...');
    final result = await Api.userModifyInfo(
      nickName: usernameController.text,
      gender: gender.value,
      age: int.parse(ageController.text),
      code: cityCode,
      label: tagList.join(","),
      personSign: introductionController.text,
      logo: avatarUrl,
    );
    SmartDialog.dismiss();
    if (result) {
      EasyToast.show('修改成功');
      Get.back();
    }
  }
}
