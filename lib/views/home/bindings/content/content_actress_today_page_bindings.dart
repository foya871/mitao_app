import 'package:get/get.dart';

import '../../controllers/content/content_actress_today_page_controller.dart';

class ContentActressTodayPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ContentActressTodayPageController());
  }
}
