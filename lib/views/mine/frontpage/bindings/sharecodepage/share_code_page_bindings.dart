import 'package:get/get.dart';
import 'package:mitao_app/views/mine/share/controllers/share_page_controller.dart';

class ShareCodePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SharePageController());
  }
}
