/*
 * @Author: wangdazhuang
 * @Date: 2024-08-30 15:55:20
 * @LastEditTime: 2024-08-31 15:03:56
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/mine/frontpage/controller/mine_index_controller.dart
 */
import 'dart:async';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/mine/daily_signin_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:get/get.dart';
import '../../../../components/easy_toast.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/announcement/announcement.dart';
import '../../../storage_service.dart';
import '../../../user_service.dart';
import '../../../../utils/ad_jump.dart';

class MineIndexController extends GetxController {
  final service = Get.find<StorageService>();
  int count = 0;
  final us = Get.find<UserService>();
  String vipSrc = AppImagePath.mine_img_vip_open;
  String vipTitle = "你还未开通会员";
  var gold = 0.0.obs;
  var signData = DailySignInRespModel();
  bool isCheckIn = false;
  int checkDayNo = 0; //已经签到的第几天
  bool loginOut = false; //是否退出
  var appUrl = ''.obs;

  final List<String> titles = [
    '我的购买',
    '签到福利',
    '我赞过的',
    '观看记录',
    '我的下载',
    '加入的圈子',
    '官方社群',
    '应用推荐',
    '邀请码',
    '在线客服',
  ];

  final List<String> titlesWeb = [
    '我的购买',
    '签到福利',
    '我赞过的',
    '观看记录',
    // '我的下载',
    '加入的圈子',
    '官方社群',
    '应用推荐',
    '邀请码',
    '在线客服',
  ];

  final List<String> images = [
    'assets/mine/functions/mine_function_purchased.png',
    'assets/mine/functions/mine_function_sign_in.png',
    'assets/mine/functions/mine_function_like.png',
    'assets/mine/functions/mine_function_watch_records.png',
    'assets/mine/functions/mine_function_download.png',
    'assets/mine/functions/mine_function_network.png',
    'assets/mine/functions/mine_function_officail.png',
    'assets/mine/functions/mine_function_app_recommend.png',
    'assets/mine/functions/mine_function_invete_code.png',
    'assets/mine/functions/mine_function_service.png',
  ];

  final List<String> imagesWeb = [
    // 'assets/mine/img_mine_tab_minepost.png',
    // 'assets/mine/img_mine_tab_minecollection.png',
    // 'assets/mine/img_mine_tab_shop.png',
    // 'assets/mine/img_mine_tab_watchhistory.png',
    // 'assets/mine/img_mine_tab_online_service.png',
    // 'assets/mine/img_mine_tab_groups.png',
    // 'assets/mine/img_mine_tab_apps.png'
    'assets/mine/functions/mine_function_purchased.png',
    'assets/mine/functions/mine_function_sign_in.png',
    'assets/mine/functions/mine_function_like.png',
    'assets/mine/functions/mine_function_watch_records.png',
    // 'assets/mine/functions/mine_function_download.png',
    'assets/mine/functions/mine_function_network.png',
    'assets/mine/functions/mine_function_officail.png',
    'assets/mine/functions/mine_function_app_recommend.png',
    'assets/mine/functions/mine_function_invete_code.png',
    'assets/mine/functions/mine_function_service.png',
  ];

  /// 5 下载 web 没有
  final List<int> indexNum = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  final List<int> indexNumWeb = [1, 2, 3, 4, 6, 7, 8, 9, 10];

  get userInfo => us.user;

  Future getUserInfo() async {
    await us.updateAPIUserInfo();
    count = userInfo.freeWatches! - userInfo.watched! > 0
        ? userInfo.freeWatches! - userInfo.watched!
        : 0;
    vipSrc = us.isVIP
        ? AppImagePath.mine_img_vip_upgrade
        : AppImagePath.mine_img_vip_open;
    vipTitle = userInfo.expiredVip!.isEmpty
        ? "你还未开通会员"
        : '${Utils.dateFmt(userInfo.expiredVip!, [
                "yyyy",
                "-",
                "mm",
                "-",
                "dd"
              ])}到期';
    loginOut = userInfo.loginStatus == 2 ? true : false;
    update();
  }

  get assets => us.assets;

  Future getAssetsInfo() async {
    await us.updateAPIAssetsInfo();
    gold.value = us.assets.gold!;
    update();
  }

  Future getDailySignIn() async {
    signData = await httpInstance.get(
        url: "checkin/taskList", complete: DailySignInRespModel.fromJson);
    if (signData.isNull) return;
    isCheckIn = signData.status == 1 ? true : false;
    checkDayNo = signData.dayNo!;
    update();
  }

  Future<void> postCheckIn() async {
    await httpInstance.post(url: "checkin/today");
    getAssetsInfo();
  }

  Future<void> getAppUrl() async {
    final ann = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    if (ann is AnnouncementModel) {
      appUrl.value = ann.appCenterUrl!;
    }
  }

  ///回调通知刷新
  void controllRefreshPage() {
    getUserInfo();
    getAssetsInfo();
    // getDailySignIn();
  }

  @override
  void onInit() {
    super.onInit();
    // getUserInfo();
    // getAssetsInfo();
    // getDailySignIn();
    // Get.find<UserService>().addListener(() => {
    //       getDailySignIn(),
    //     });
    getAppUrl();
  }

  void jumpAccount() {
    if (service.isMineFirst == false) {
      service.saveMineFirst(true);
      Get.toNamed(Routes.accountcredentials);
    }
  }

  void onCLickNavigation(int index) {
    switch (index) {
      case 1: //我的购买
        Get.toNamed(Routes.minebuy);
        break;
      case 2: //签到福利
        Get.toNamed(Routes.welfare);
        break;
      case 3: //我赞过的
        Get.toNamed(Routes.mine_liked);
        break;
      case 4: //观看记录
        Get.toNamed(Routes.watch);
        break;
      case 5: //我的下载
        Get.toNamed(Routes.download);
        break;
      case 6: //加入的圈子
        Get.toNamed(Routes.group);
        break;
      case 7: //官方社群
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "官方社群"});
        break;
      case 8: //应用推荐
        if (appUrl.value.isEmpty) {
          EasyToast.show("暂无应用推荐");
        } else {
          jumpExternalAddress(appUrl.value, null);
        }
        break;
      case 9: // 邀请码
        Get.toNamed(Routes.invitecodepage);
        break;
      case 10: // 在线客服
        kOnLineService();
        break;
    }
  }
}
