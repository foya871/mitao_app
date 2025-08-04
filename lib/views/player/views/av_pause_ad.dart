/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 09:06:25
 * @LastEditTime: 2025-01-11 13:35:06
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_pause_ad.dart
 */

import 'package:flutter/material.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/extension.dart';

import '../controllers/video_play_controller.dart';

class AvPauseAd extends StatelessWidget {
  final VideoPlayController vc;
  const AvPauseAd({super.key, required this.vc});

  _tapAd() {
    final ad = vc.pauseAd;
    if (ad == null) return;
    kAdjump(ad, ad.adId ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    Size adSize = const Size(250, 143);
    Size xSize = const Size(25, 25);
    Size size = Size(adSize.width + xSize.width + 5, adSize.height);

    if (!vc.showPauseAd) return const SizedBox.shrink();
    if (vc.pauseAd == null) return const SizedBox.shrink();
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.2),
        alignment: Alignment.center,
        child: SizedBox(
          width: size.width,
          height: size.height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: adSize.width,
                height: adSize.height,
                child: ImageView(
                  src: vc.pauseAd?.adImage ?? '',
                ),
              ).onTap(_tapAd),
              Image.asset(
                'assets/player/player_cancel_btn.png',
                width: xSize.width,
                height: xSize.height,
              ).onTap(() {
                vc.showPauseAd = false;
                vc.update();
              })
            ],
          ),
        ),
      ),
    );
  }
}
