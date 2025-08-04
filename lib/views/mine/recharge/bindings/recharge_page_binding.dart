import 'package:mitao_app/views/mine/recharge/controllers/recharge_page_controller.dart';
import 'package:get/get.dart';

class RechargePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => RechargePageController(),
    );
  }
}
