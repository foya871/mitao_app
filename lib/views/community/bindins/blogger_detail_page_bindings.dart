import 'package:get/get.dart';
import 'package:mitao_app/views/community/controllers/blogger_detail_page_controller.dart';

class BloggerDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BloggerDetailPageController());
  }
}
