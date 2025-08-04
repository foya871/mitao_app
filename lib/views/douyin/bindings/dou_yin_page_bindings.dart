/*
 * @Author: wangdazhuang
 * @Date: 2024-11-29 09:03:14
 * @LastEditTime: 2024-11-29 10:17:51
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/douyin/bindings/dou_yin_page_bindings.dart
 */
import 'package:get/get.dart';
import 'package:mitao_app/views/douyin/controllers/dou_yin_page_controller.dart';
import 'package:mitao_app/views/douyin/controllers/dou_yin_tab_discover_controller.dart';
import 'package:mitao_app/views/short_video_player/short_video_player_page_bindings.dart';

class DouYinPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DouYinPageController());
    Get.lazyPut(() => DouYinTabDiscoverController());

    // ///推荐
    // Get.lazyPut(
    //     () => ShortVideoPlayerV1Controller(
    //         type: ShortVideoPlayTypeValue.recommend),
    //     tag: ShortVideoPlayTypeValue.recommend);

    ShortVideoPlayerPageBindings().dependencies();
  }
}
