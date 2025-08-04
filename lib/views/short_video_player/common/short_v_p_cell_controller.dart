import 'dart:async';

import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';
import '../../../../components/generic_player/generic_player.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../http/api/api.dart';
import '../../../../model/play/cdn_model.dart';
import '../../../../utils/busy_future.dart';
import '../../../../utils/logger.dart';
import '../../../popups/buy_fail_dialog.dart';
import '../../user_service.dart';
import '../short_video_player_page_controller.dart';
import 'popup/short_confirm_buy_video_bottom_sheet.dart';
import 'short_video_model.dart';

class ShortVPCellController extends GetxController with BusyFuture, StateMixin {
  late final ShortVideoModel _video;
  final _videoInited = Completer<bool>(); // _video 是否初始化

  final muted = false.obs;

  final playerController = GenericPlayerController();
  late ShortVideoPlayerPageController pageController;
  final clearMode = false.obs;

  ///清屏模式
  void toggleClearMode() {
    clearMode.value = !clearMode.value;
    update();
  }

  void init(
    ShortVideoModel video, {
    required ShortVideoPlayerPageController pageController,
  }) {
    logger.d('init video index:${video.index}, ${video.base.title}');
    if (!_videoInited.isCompleted) {
      _video = video;
      this.pageController = pageController;

      refreshPlayer();
      _videoInited.complete(true);
    }
  }

  ShortVideoModel get video => _video;

  void _playOrPause() {
    if (isClosed) return;
    if (pageController.pageVisible &&
        pageController.currentIndex == video.index) {
      playerController.play();
    } else {
      playerController.pause();
    }
  }

  void onPageVisibleChange(bool pageVisible) => _playOrPause();

  void onPageIndexChange(int pageIndex) => _playOrPause();

  void onTapGoldBuy() => _buyAction();

  void onTapSelectCdnConfirm(CdnRsp cdnRsp) {
    if (video.detail == null) return;
    if (cdnRsp.id == video.detail!.cdnRes?.id) return;
    video.detail!.cdnRes = cdnRsp;
    refreshPlayer();
  }

  void onToggleVolume() {
    if (muted.value) {
      playerController.setVolume(100);
    } else {
      playerController.setVolume(0);
    }
  }

  void _reloadAfterBuySuccess() {
    video.fetchDetail(forceRetry: true);
    waitLoadingDetail();
  }

  // 购买
  Future _buyAction() async {
    if (video.detail == null) return;
    final detail = video.detail!;
    final userService = Get.find<UserService>();
    final goldOk = userService.checkGold(detail.price!);
    if (!goldOk) {
      BuyFailDialog.toRecharge().show();
      return;
    }
    ShortConfirmBuyVideoBottomSheet(
      detail.price!,
      onTapGoldBuy: goldOk
          ? () async {
              final ok = await FutureLoadingDialog(
                Api.purVideo(videoId: detail.videoId!),
                tips: '购买中...',
              ).show();
              if (ok != true) return;
              EasyToast.show('购买成功!');
              Get.find<UserService>().updateAPIAssetsInfo();
              _reloadAfterBuySuccess();
            }
          : null,
      onTapCouponBuy: null,
    ).show();
  }

  // Future<void> toggleMute() async {
  //   final volume = webVolume.value;
  //   if (volume != 100) {
  //     await player?.setVolume(100);
  //     webVolume.value = 100;
  //   } else {
  //     await player?.setVolume(0);
  //     webVolume.value = 0;
  //   }
  // }

  Future<void> refreshPlayer() async {
    final detail = await _video.fetchDetail();
    if (isClosed) return;
    if (detail == null) return;
    final videoURL = detail.authPlayUrl;
    logger.d('播放地址>>>>>$videoURL');
    // 全部刷新
    change(null, status: RxStatus.success());
  }

  void onVolume(double vol) {
    if (isClosed) return;
    muted.value = vol == .0;
    pageController.volume = vol;
  }

  void waitLoadingDetail({bool forceRetry = false}) async {
    change(null, status: RxStatus.loading());
    await _videoInited.future;
    await _video.fetchDetail(forceRetry: forceRetry);
    if (isClosed) return;
    if (_video.detail == null) {
      change(null, status: RxStatus.error());
    } else {
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    logger.d('Short cell set onInit ...');
    waitLoadingDetail();
    super.onInit();
  }

  @override
  void onClose() {
    logger
        .d('short player dispose index:${_video.index}, ${_video.base.title}');
    // _disposePlayer();

    super.onClose();
  }
}
