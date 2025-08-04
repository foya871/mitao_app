import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/ImageView.dart';
import '../../../../components/common_permission_alert.dart';
import '../../../../components/image_picker/easy_image_picker.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../generate/app_image_path.dart';
import 'controller/edit_userinfo_controller.dart';

class EditUserHeadPage extends StatefulWidget {
  const EditUserHeadPage({super.key});

  @override
  State<StatefulWidget> createState() => _EditUserHeadPage();
}

class _EditUserHeadPage extends State<EditUserHeadPage> {
  Uint8List? _imgFile;
  bool isShowCliop = false;
  final controller = Get.find<EditUserInfoController>();

  void _showPicker() {
    if (!controller.us.isVIP) {
      permission_alert(context, desc: "您还不是会员,会员才可以修改！", oktitle: "去开通",
          okAction: () {
        Get.toNamed(Routes.vip);
      });
      return;
    }
    if (kIsWeb) {
      _pickImage(3);
      return;
    }
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Container(
              child: Wrap(
                children: <Widget>[
                  ListTile(
                      leading: const Icon(Icons.photo_library),
                      title: const Text('相册'),
                      onTap: () {
                        _pickImage(1);
                        Navigator.of(context).pop();
                      }),
                  ListTile(
                    leading: const Icon(Icons.photo_camera),
                    title: const Text('拍照'),
                    onTap: () {
                      _pickImage(2);
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  Future<void> _pickImage(int index) async {
    final imageFile = index == 2
        ? await EasyImagePicker.pickSingleImageGrantCamera()
        : await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (!mounted) return;
    if (bytes != null) {
      setState(() {
        isShowCliop = true;
        _imgFile = bytes;
      });
      controller.postUploadImg(_imgFile!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Styles.color.bgColor,
      splashColor: Styles.color.bgColor,
      onTap: () => _showPicker(),
      child: SizedBox(
        width: double.maxFinite,
        height: 100.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Visibility(
                    visible: isShowCliop,
                    child: ClipOval(
                      child: _imgFile != null
                          ? Image.memory(
                              _imgFile!,
                              fit: BoxFit.cover,
                              width: 100.w,
                              height: 100.w,
                            )
                          : SizedBox.square(dimension: 100.w),
                    ),
                  ),
                  Visibility(
                    visible: !isShowCliop,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100.w),
                      child: ImageView(
                        src: "${controller.userInfo.logo}",
                        width: 100.w,
                        height: 100.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      color: COLOR.hexColor('#80000000'),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Image.asset(
                    AppImagePath.mine_img_mine_edit_camera,
                    width: 30.w,
                    height: 30.w,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
