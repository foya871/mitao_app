import 'package:get/get.dart';
import 'package:mitao_app/views/playlist/controllers/playlist_detail_page_controller.dart';

class PlaylistDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PlaylistDetailPageController());
  }
}
