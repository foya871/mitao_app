import 'dart:async';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/easy_button.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/safe_state.dart';
import 'package:mitao_app/env/environment_service.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:mitao_app/model/advertisements/ad_resp_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/app_service.dart';
import 'package:mitao_app/views/storage_service.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../assets/styles.dart';

class LaunchAdPage extends StatefulWidget {
  const LaunchAdPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _LaunchAdPageState();
  }
}

class _LaunchAdPageState extends SafeState<LaunchAdPage> {
  late Timer _timer;
  final _currentTimer = ValueNotifier<int>(5);
  List<AdvertisementInfos> ads = [];

  @override
  void initState() {
    ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.START);
    setState(() {});
    _timer = Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        if (_currentTimer.value > 0) {
          _currentTimer.value -= 1;
        } else {
          timer.cancel();
        }
      },
    );
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildAds() {
    if (ads.isEmpty) {
      return Positioned.fill(
          child: Image.asset(AppImagePath.icon_bg_splash,
              width: Get.width, height: Get.height));
    }
    var itemH = Get.height;
    final adLength = ads.length;
    if (adLength > 1) itemH = (Get.height - 5.w * (adLength - 1)) / adLength;
    final placeHolder = adLength == 1
        ? AppImagePath.icon_bg_splash
        : AppImagePath.icon_placeholder;
    return Positioned.fill(
        child: Column(
      children: ads
          .mapIndexed(
            (index, e) => ImageView(
              width: Get.width,
              height: itemH,
              src: ads[index].adImage ?? '',
              fit: BoxFit.fill,
              defaultPlace: placeHolder,
            )
                .onTap(() => kAdjump(ads[index], ads[index].adId))
                .marginBottom(index == adLength - 1 ? 0 : 5.w),
          )
          .toList(),
    ));
  }

  void _enterMain() async {
    if (_currentTimer.value == 0 || kDebugMode) {
      final networkInitCompleter = Get.find<AppService>().networkInitCompleter;
      if (networkInitCompleter.isCompleted) {
        final err = await networkInitCompleter.future;
        if (err != null) {
          EasyToast.show("初始化失败,请退出重试!");
          return;
        }
      } else {
        // 如果请求还未结束，转个圈圈?
        EasyToast.show("初始化中，请稍候.");
        return;
      }

      final hasToken = Get.find<StorageService>().token?.isNotEmpty;
      if (GetPlatform.isWeb) {
        if (hasToken == false) {
          EasyToast.show("初始化失败,请退出重试!");
          return;
        }
      } else {
        if (hasToken == false || Environment.androidiOSAPI.isEmpty) {
          EasyToast.show("初始化失败,请退出重试!");
          return;
        }
      }
      Get.offHome();
    }
  }

  Widget _buildOkBtn() {
    final nativeChooseFail =
        !GetPlatform.isWeb && Environment.androidiOSAPI.isEmpty;
    if (nativeChooseFail) return const SizedBox.shrink();
    return Positioned(
      right: 15.w,
      top: kToolbarHeight,
      child: ValueListenableBuilder(
        valueListenable: _currentTimer,
        builder: (context, value, child) {
          final txt = _currentTimer.value > 0 ? '${_currentTimer.value}' : '跳过';
          return EasyButton(
            txt,
            backgroundColor: Colors.black.withOpacity(0.8),
            width: 90.w,
            height: 35.w,
            borderRadius: BorderRadius.circular(17.5.w),
            textStyle: kTextStyle(Colors.white,
                fontsize: 16.w, weight: FontWeight.bold),
            onTap: _enterMain,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          image:
              DecorationImage(image: AssetImage(AppImagePath.icon_bg_splash))),
      child: Stack(
        children: [
          _buildAds(),
          _buildOkBtn(),
        ],
      ),
    );
  }
}
