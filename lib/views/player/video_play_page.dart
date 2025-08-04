/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-01-11 15:59:30
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/player/video_play_page.dart
 */

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:mitao_app/views/player/views/av_discount_new.dart';
import 'package:mitao_app/views/player/views/av_pause_ad.dart';
import 'package:mitao_app/views/player/views/player_tab_widget.dart';
import 'package:mitao_app/views/player/views/permission_top_right_tip.dart';
import 'package:mitao_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../utils/color.dart';
import 'views/av_player_loading.dart';
import 'views/full_ad_view.dart';
import 'views/media_kit_custom_controls.dart' as custom;

class VideoPlayPage extends StatelessWidget {
  const VideoPlayPage({super.key});

  void _autoplayAction(VideoPlayController controller) {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        controller.player?.play();
        timer.cancel();
      },
    );
  }

  _buildPlayerBox(BuildContext context, VideoPlayController controller) {
    if (!controller.playerInitialized) return const SizedBox.shrink();
    if (controller.player == null) return const SizedBox.shrink();
    final videoH = VideoPlayController.videoH;
    final themColor = COLOR.primaryColor;
    final key = Key('${controller.currentVideo.videoId ?? 0}');
    final themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
    );
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );

    final h = MediaQuery.of(context).size.height;
    return Video(
      width: double.infinity,
      height: isFullscreen(context) ? h : VideoPlayController.videoH,
      key: key,
      controller: controller.playerVC!,
      controls: (videoState) => controls,
      onEnterFullscreen: () async {
        _autoplayAction(controller);
      },
      onExitFullscreen: () async {
        _autoplayAction(controller);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = Get.width;
    final h = (1 / VideoPlayController.aspRatio) * w;
    final _ = Get.find<VideoPlayController>();
    return VisibilityDetector(
      key: const Key('video-player-key'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 0) {
          ///页面消失了
          final isLive = Get.isPrepared<VideoPlayController>() ||
              Get.isRegistered<VideoPlayController>();
          if (isLive) {
            ///控制器已经初始化了
            _.player?.pause();
          }
        }
      },
      child: PopScope(
        canPop: kIsWeb,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;
          // 系统级别导航栈 退出程序
          onExitPlayer();
        },
        child: SafeArea(
          bottom: false,
          top: true,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: GetBuilder<VideoPlayController>(
              init: _,
              autoRemove: false,
              builder: (__) {
                if (_.currentVideo.videoId == 0) return const AvPlayerLoading();
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: w > Get.height ? Get.height : h,
                      width: double.infinity,
                      child: Stack(
                        children: [
                          _buildPlayerBox(context, _),
                          PermissionTopRightTip(vc: _),
                          AvPauseAd(vc: _),
                          FullAdView(vc: _),
                        ],
                      ),
                    ),
                    AvDiscountNew(vc: _),
                    AvplayerTabWidget(vc: _)
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  onExitPlayer() {
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    Get.back();
  }
}
