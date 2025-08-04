import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/extension.dart';

import '../../app_prepare.dart';
import '../../assets/styles.dart';
import '../../components/announcement/line_failure_dialog.dart';
import '../../components/easy_toast.dart';
import '../../components/popup/dialog/future_loading_dialog.dart';
import '../../env/environment_service.dart';
import '../../http/api/api.dart';
import '../../routes/routes.dart';
import '../storage_service.dart';
import '../../utils/color.dart';
import '../../utils/logger.dart';

class NoSignalPage extends StatefulWidget {
  const NoSignalPage({super.key});

  @override
  State<NoSignalPage> createState() => _NoSignalPageState();
}

class _NoSignalPageState extends State<NoSignalPage> {
  RxList<String> domains = <String>[].obs;
  RxString serviceAddress = "".obs;

  @override
  void initState() {
    super.initState();
    initOfficialInfo();
  }

  initOfficialInfo() {
    getJsonInOfficialAddress();
    getCustomerService();
  }

  getJsonInOfficialAddress() async {
    try {
      final option = BaseOptions(connectTimeout: const Duration(seconds: 30));
      final response =
          await Dio(option).get(Environment.backupOfficialAddressJson);
      if (response.data != null) {
        List<String> items = List<String>.from(response.data);
        domains.assignAll(items);
      }
    } catch (e) {
      logger.e(e);
    }
  }

  //客服
  getCustomerService() async {
    final storageService = Get.find<StorageService>();
    String domain = storageService.getLastSuccessDomain;
    if (domain == "" || domain.isEmpty) {
      return;
    }
    String deviceId = storageService.deviceId ?? "";
    if (deviceId == "" || deviceId.isEmpty) {
      return;
    }
    final response = await Api.getNewCustomerService(domain, deviceId);
    if (response == "" || response.isEmpty) {
      return;
    }
    final signUrl =
        domain.replaceAll("api/", "") + response.replaceAll("//", "/");
    serviceAddress.value = signUrl;
  }

  @override
  Widget build(BuildContext context) {
    return newBodyView();
  }

  newBodyView() {
    return Scaffold(
      backgroundColor: COLOR.color_F5F5F5,
      body: Center(
        child: Obx(() => showLineFailureDialog(
            Environment.backupOfficialEmail, serviceAddress.value, domains)),
      ),
    );
  }

  oldBodyView() {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.wifi_off,
              color: Styles.color.primary,
              size: 40.w,
            ),
            SizedBox(height: 10.w),
            Text(
              '点击以重新加载\n请确认你的网络连接情况良好.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Styles.color.greyWhiteText),
            ),
          ],
        ).onTap(_onTap),
      ),
    );
  }

  void _onTap() async {
    await FutureLoadingDialog(AppPrepare.init(), tips: '正在选择最佳线路...').show();
    if (!Environment.apiLinesOk) {
      EasyToast.show('选线失败了~');
      return;
    }
    if (Environment.apiLinesOk) {
      Get.offNamed(Routes.launch);
    }
  }
}
