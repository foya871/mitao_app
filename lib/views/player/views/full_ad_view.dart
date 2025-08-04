import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/model/advertisements/ad_resp_model.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/player/controllers/video_play_controller.dart';

import '../../../assets/styles.dart';
import '../../../components/ImageView.dart';
import '../../../components/easy_button.dart';
import '../../../utils/ad_jump.dart';

class FullAdView extends StatelessWidget {
  final VideoPlayController vc;
  const FullAdView({
    super.key,
    required this.vc,
  });

  VideoPlayController get _ => vc;
  AdvertisementInfos? get _ad => vc.fullAd;
  String get _btnTxt =>
      _.fullAdTimerCount > 0 ? '${_.fullAdTimerCount}s' : '跳过';

  void _dismissAd() {
    _.showFullAd = false;
    _.showPauseAd = false;
    _.player?.play();
    _.update();
  }

  void jumpAd() => jumpExternalAddress(
        _ad!.adJump ?? '',
        {
          "adId": _ad!.adId ?? 0,
          "forceAd": _forceAd,
        },
      );

  bool get _forceAd => _.currentVideo.forceAd ?? false;
  @override
  Widget build(BuildContext context) {
    final hasAd = _.playerInitialized && _ad != null && _.showFullAd;
    if (!hasAd) return const SizedBox.shrink();
    return Positioned.fill(
      child: Stack(
        children: [
          ImageView(
            src: _ad!.adImage ?? '',
            width: double.infinity,
            height: VideoPlayController.videoH,
            fit: BoxFit.fill,
          ).onTap(() => jumpAd()),
          Positioned(
            right: 12.w,
            bottom: 12.w,
            child: EasyButton(
              _btnTxt,
              textStyle: kTextStyle(Colors.white, fontsize: 14.w),
              width: 80.w,
              height: 30.w,
              backgroundColor: Colors.black.withOpacity(0.8),
              borderRadius: BorderRadius.circular(15.w),
              onTap: () {
                if (_.fullAdTimerCount > 0) {
                  jumpAd();
                  return;
                }
                if (_forceAd == true) {
                  ///跳转
                  jumpAd();
                  _dismissAd();
                  return;
                }
                _dismissAd();
              },
            ),
          )
        ],
      ),
    );
  }
}
