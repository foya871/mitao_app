import 'package:get/get.dart';
import 'package:mitao_app/views/community/controllers/community_detail_page_controller.dart';

class CommunityDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CommunityDetailPageController());
  }
}
