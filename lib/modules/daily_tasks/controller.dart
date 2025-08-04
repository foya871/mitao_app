import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/model/sign_in_mission_model/sign_in_mission_model.dart';
import 'package:mitao_app/modules/sign_in/controller.dart';
import 'package:mitao_app/repositories/sign_in.dart';

class DailyTasksController extends GetxController {
  List<SignInMissionModel> missions = [];

  /// 任务状态：1-未完成，2-未领取，3-已领取
  /// 任务详细类型
  /// (1-评论/回复;
  /// 2-分享邀请;
  /// 3-社区发帖;
  /// 4-首次充值;
  /// 5-购买金币视频;
  /// 6-签到;
  /// 10-兑换)
  ///
  void initMissions() async {
    missions = await SiginInRepositoryImpl().fetchMissions();
    update();
  }

  bool _isFetchIng = false;

  void getMissionIntegral(int missionId) async {
    if (_isFetchIng) {
      return;
    }
    _isFetchIng = true;
    SmartDialog.showLoading(
      msg: '领取积分...',
      clickMaskDismiss: false,
      usePenetrate: false,
      displayTime: null,
    );
    await SiginInRepositoryImpl().fetchSigninReceiveIntegral(missionId);

    SmartDialog.dismiss();
    _isFetchIng = false;
    EasyToast.show("领取成功");
    initMissions();
    Get.find<SignInController>().initSignInInfo();
  }

  /// 点击评论回复 跳转 社区页面
  /// 点击分享  跳转 分享
  /// 点击社区发布 跳转 社区页面
  /// 点击首充  跳转 充值页面
  /// 点击购买金币视频 跳转 首页推荐
}
