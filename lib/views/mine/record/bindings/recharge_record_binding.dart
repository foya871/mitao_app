import 'package:mitao_app/views/mine/record/controllers/recharge_record_controller.dart';
import 'package:get/get.dart';

class RechargeRecordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => RechargeRecordController(),
    );
  }
}
