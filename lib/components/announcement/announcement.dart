/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 21:23:22
 * @FilePath: /mitao_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/activity/activity_model.dart';
import 'package:mitao_app/model/advertisements/ad_resp_model.dart';
import 'package:mitao_app/model/advertisements/app_update.dart';
import 'package:mitao_app/model/announcement/announcement.dart';
import 'package:mitao_app/model/announcement/home_activity.dart';

import 'package:mitao_app/utils/ad_jump.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';
import 'package:mitao_app/utils/logger.dart';
import '../../assets/assets.dart';
import '../../http/api/api.dart';
import 'notice_box.dart';
import 'open_screen_ads.dart';
import 'version_update_box.dart';
import 'vertical_group_ads.dart';

///作为安卓更新用的
Future<String?> fetchLandMarkURL() async {
  try {
    final result = await Api.getShareLink();
    final url = result?.url ?? '';
    return url;
  } catch (e) {
    logger.d('$e');
    return null;
  }
}

Future<AppUpdateModel?> fetchVersionUpdateModel() async {
  try {
    AppUpdateModel updates = await httpInstance.get<AppUpdateModel>(
        url: 'sys/version/update', complete: AppUpdateModel.fromJson);
    if (updates.hasNewVersion == true) return updates;
    return null;
  } catch (e) {
    return null;
  }
}

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> toastList = [];

  ///下一个或者直接消失
  // ignore: no_leading_underscores_for_local_identifiers
  void _dismissOrNextAction() {
    if (acitveIdx.value == toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityAd(ActivityModel activity) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: activity.coverPicture ?? '',
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                  defaultPlace: Assets.placeholerV,
                ).onTap(() => kAdjump(activity.actUrl, activity.actId));
              }),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white)
              .onTap(_dismissOrNextAction),
        ],
      ),
    );
  }

  AppUpdateModel? versionModel;
  String? androidApkURL;
  if (!kIsWeb) androidApkURL = await fetchLandMarkURL();

  if (!kIsWeb && justBullet == false) {
    versionModel = await fetchVersionUpdateModel();
    // versionModel = AppUpdateModel.test();
    if (versionModel != null) {
      toastList.add(VersionUpdateBox(
        model: versionModel,
        dismiss: _dismissOrNextAction,
        androidApkURL: androidApkURL,
      ));
    }
  }

  ///公告
  if (justBullet == false) {
    final model = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    // final model = AnnouncementModel.test();
    if (model != null) {
      toastList.add(NoticeBox(
        model: model,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///开屏广告
  if (justBullet == false) {
    List<AdvertisementInfos> openAds =
        initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEX_POP_ICON);
    if (openAds.isNotEmpty) {
      toastList.add(OpenScreenAds(
        models: openAds,
        dismiss: _dismissOrNextAction,
      ));
    }
  }
  //活动
  HomeActivityModel? resp = await httpInstance.get(
      url: 'activity/indexActs', complete: HomeActivityModel.fromJson);
  if (resp != null) {
    final List<ActivityModel> actList = resp.actList ?? [];
    if (actList.isNotEmpty) {
      final items = actList.slices(3);
      if (items.isNotEmpty) {
        for (List<ActivityModel> arr in items) {
          toastList.add(VerticalGroupAds(
            models: arr,
            dismiss: _dismissOrNextAction,
          ));
        }
      }
    }
  }
  if (justBullet == true && toastList.isEmpty) {
    dismissAction?.call();
  }

  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return BackdropFilter(
            filter: filter,
            child: ValueListenableBuilder(
                valueListenable: acitveIdx,
                builder: (context, value, child) {
                  return toastList[value];
                }),
          );
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if ((!kIsWeb &&
              versionModel != null &&
              versionModel.hasNewVersion == true &&
              versionModel.isForceUpdate == true)) {
            return;
          }
          _dismissOrNextAction();
        });
  }

  if (toastList.isEmpty) return;
  await showAllAds();
}
