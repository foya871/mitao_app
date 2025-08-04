import 'package:get/get.dart';
import 'package:mitao_app/views/community/controllers/community_main_page_controller.dart';

class CommunityMainPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CommunityMainPageController());
  }
}
