import 'package:mitao_app/views/mine/share/controllers/share_page_controller.dart';
import 'package:get/get.dart';

class SharePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => SharePageController(),
    );
  }
}
