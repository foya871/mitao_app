import 'package:get/get.dart';

import '../../controllers/content/content_actress_detail_page_controller.dart';

class ContentActressDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ContentActressDetailPageController());
  }
}
