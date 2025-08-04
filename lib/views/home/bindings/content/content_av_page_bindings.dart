import 'package:get/get.dart';

import '../../controllers/content/content_av_page_controller.dart';

class ContentAvPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ContentAvPageController());
  }
}
