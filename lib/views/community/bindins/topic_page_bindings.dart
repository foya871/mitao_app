import 'package:get/get.dart';
import 'package:mitao_app/views/community/controllers/topic_page_controller.dart';

class TopicPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TopicPageController());
  }
}
