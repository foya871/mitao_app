/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/player/controllers/video_play_controller.dart
 */

import 'dart:async';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:mitao_app/components/common_permission_alert.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/env/environment_service.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/advertisements/ad_resp_model.dart';
import 'package:mitao_app/model/pay/play_list_model.dart';
import 'package:mitao_app/model/play/cdn_model.dart';
import 'package:mitao_app/model/play/video_detail_model.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mitao_app/views/player/views/av_permission_ui.dart';
import '../../../components/announcement/announcement.dart';
import '../../../components/diolog/loading/loading_view.dart';
import '../../../model/play/time_discount_model.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/enum.dart';
import '../../../utils/initAdvertisementInfo.dart';

class VideoPlayController extends GetxController with StateMixin {
  static const aspRatio = 400 / 236.0;
  static double get videoH => (1 / VideoPlayController.aspRatio) * Get.width;

  bool playerInitialized = false;

  TimeDiscountModel? discountModel;
  VideoDetail currentVideo = VideoDetail.fromJson({});
  List<VideoBaseModel> guessLikeItems = List<VideoBaseModel>.of([]);
  List<PlayListModel> playLists = List<PlayListModel>.of([]);

  List<VideoBaseModel> representWorks = [];
  List<AdvertisementInfos> ads = [];

  List<CdnRsp> lines = [];

  AdvertisementInfos? pauseAd;
  bool showPauseAd = false;

  /// player相关
  VideoController? playerVC;
  Player? player;
  StreamSubscription<bool>? _completePosSubs;
  StreamSubscription<bool>? _playingSubs;

  static const permissionDialogTag = 'videoplayerrrrrr';

  ///全屏倒计时广告
  int fullAdTimerCount = 0;
  bool showFullAd = false;
  Timer? fullAdTimer;
  var fullAd = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_BEFORE);

  @override
  void onInit() {
    showAllEntranceAds(
        justBullet: true,
        dismissAction: () {
          Get.find<UserService>().updateAPIAssetsInfo();
          final id = int.tryParse(Get.parameters['id'] ?? '') ?? 0;
          fetchVideoDetailByVideoId(id);
          getAllLines();
          getTimeDiscount();
          initPlayListData(id);
          ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.PLAY_PAGE);
        });
    super.onInit();
  }

  @override
  void onClose() {
    logger.d("destroy called,release memory!");
    _reportHistory();
    _playingSubs?.cancel();
    _completePosSubs?.cancel();
    super.onClose();
  }

  ///切换播放源
  fetchVideoDetailByVideoId(int videoId) async {
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchVideoDetailById(videoId: videoId);
    if (resp == null) {
      change(null, status: RxStatus.empty());
      return;
    }
    change(null, status: RxStatus.success());
    currentVideo = resp;
    _updateUI();
    representWorks = currentVideo.serialVideos ?? [];
    final playPath = currentVideo.authPlayUrl;
    changePlayPath(playPath);
    _getGuessLikeList(videoId: videoId, mark: currentVideo.mark ?? 1);
  }

  ///重置全屏广告
  void resetlFullAd() {
    fullAdTimer?.cancel();
    showFullAd = false;
    fullAd = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_BEFORE);
    if (fullAd != null) {
      fullAdTimerCount = fullAd!.minStaySecond ?? 15;
    }
  }

  ///全屏广告倒计时
  _fullAdCountDown() {
    if (fullAd == null || !showFullAd) return;
    fullAdTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (fullAdTimerCount > 0) {
          fullAdTimerCount -= 1;
        } else {
          fullAdTimer?.cancel();
        }
        _updateUI();
      },
    );
  }

  ///覆盖广告
  _showFullAd() {
    showFullAd = true;
    _fullAdCountDown();
    _updateUI();
  }

  void _resetBeforePlay() {
    pauseAd = initWeightAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    resetlFullAd();
    playerInitialized = false;
  }

  ///更换播放源
  changePlayPath(String videoURL) async {
    _resetBeforePlay();
    if (player == null) {
      _initPlayController(videoURL);
    } else {
      await _reportHistory();
      await player?.pause();
      await player?.stop();
      player?.open(Media(videoURL), play: false).then((___) {
        playerInitialized = true;
        _showFullAd();
        _updateUI();
      });
    }
  }

  ///初始化播放器
  _initPlayController(String videoURL) {
    logger.d("playPath:>>>>$videoURL");
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () {
        playerInitialized = true;
        _showFullAd();
      },
    );
    player = Player(configuration: config);
    playerVC = VideoController(
      player!,
      configuration: VideoControllerConfiguration(
        enableHardwareAcceleration: !GetPlatform.isAndroid,
      ),
    );
    player!.open(Media(videoURL), play: false);
    _addVideoListeners();
  }

  void _updateUI() => update();

  ///添加监听器
  void _addVideoListeners() {
    ///是否正在播放
    _playingSubs = player!.stream.playing.listen((event) {
      if (event) {
        ///正在播放
        if (showPauseAd) {
          showPauseAd = false;
          _updateUI();
        }
      } else {
        ///暂停了
        if (!showPauseAd) {
          showPauseAd = true;
          _updateUI();
        }
      }
    });

    ///播放完成
    _completePosSubs = player!.stream.completed.listen((event) {
      if (event) {
        if (currentVideo.canWatch == false) {}
        player?.seek(Duration.zero).then((_) {
          player?.play();
        });
      }
    });
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    currentVideo.cdnRes = resp;
    changePlayPath(Environment.buildAuthPlayUrlString(
      videoUrl: currentVideo.videoUrl,
      authKey: currentVideo.authKey,
      id: resp.id,
    ));
  }

  /// 权限弹框
  void showFullPermissionUI() {
    if (SmartDialog.checkExist(tag: VideoPlayController.permissionDialogTag)) {
      return;
    }
    SmartDialog.show(
      alignment: Alignment.center,
      clickMaskDismiss: true,
      tag: VideoPlayController.permissionDialogTag,
      useAnimation: false,
      keepSingle: true,
      builder: (context) {
        return AvPermissionUI(
          model: currentVideo,
          payAction: () {
            buyAction();
            SmartDialog.dismiss(tag: VideoPlayController.permissionDialogTag);
          },
        );
      },
    );
  }

  ///猜你喜欢
  Future _getGuessLikeList({required int videoId, required int mark}) async {
    final items =
        await Api.fetchGuessLikeVideoList(videoId: videoId, mark: mark);
    if (items != null) {
      guessLikeItems = items;
      _updateUI();
    }
  }

  ///限时折扣
  Future getTimeDiscount() async {
    if (discountModel != null) return;
    final resp = await Api.timeDiscount();
    if (resp != null) discountModel = resp;
    _updateUI();
  }

  ///播单列表
  Future initPlayListData(int videoId) async {
    final players = await httpInstance.get<PlayListModel>(
        url: 'playlist/recommendList',
        queryMap: {'pageSize': 10, 'page': 1, 'videoId': videoId},
        complete: PlayListModel.fromJson);
    if (players != null) {
      playLists = players;
    }
  }

  VideoDetail get _video => currentVideo;
  //点赞
  toggleLikeVideo() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleLikeVideo(
              videoId: _video.videoId ?? 0, liked: _video.like ?? false);
        });
    if (resp) {
      currentVideo.like = !currentVideo.like!;
      currentVideo.fakeLikes = currentVideo.like!
          ? currentVideo.fakeLikes! + 1
          : currentVideo.fakeLikes! - 1;
      _updateUI();
    }
  }

  //收藏
  toggleFavVideo() async {
    final resp = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.toggleFavVideo(
            videoId: _video.videoId ?? 0, faved: _video.favorite ?? false);
      },
    );
    if (resp) {
      currentVideo.favorite = !currentVideo.favorite!;
      _updateUI();
    }
  }

  /// 购买
  buyAction() async {
    final ok = Get.find<UserService>().checkGold(currentVideo.price!);
    if (!ok) {
      permission_alert(
        Get.context!,
        desc: "余额不足,请前往充值",
        oktitle: "去充值",
        okAction: () {
          Get.toNamed(Routes.recharge);
        },
      );
      return;
    }

    final resp = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.purVideo(videoId: _video.videoId ?? 0);
      },
    );
    if (resp) {
      currentVideo.canWatch = true;
      SmartDialog.showToast("购买成功!", alignment: Alignment.center);
      fetchVideoDetailByVideoId(currentVideo.videoId!);
      Get.find<UserService>().updateAPIAssetsInfo();
    }
  }

  ///关注
  focusVideoAuthor() async {
    final resp = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.focusAction(
            userId: currentVideo.userId!, attention: currentVideo.attention!);
      },
    );
    if (resp) {
      currentVideo.attention = !currentVideo.attention!;
      _updateUI();
    }
  }

  /// 获取全部的线路
  Future getAllLines() async {
    final rsp = await Api.fetchCdnLines();
    if (rsp != null) {
      lines = rsp;
    }
  }

  ///上报观影记录
  _reportHistory() async {
    if (player == null) return;
    if (currentVideo.canWatch == false) return;
    final postion = player!.state.position.inSeconds;
    if (postion < 5) return;
    //上报
    await Api.reportWatchRecord(
        duration: currentVideo.playTime ?? 0,
        lookType: _lookType(),
        videoId: currentVideo.videoId ?? 0,
        progress: postion);
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = currentVideo.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }
}
