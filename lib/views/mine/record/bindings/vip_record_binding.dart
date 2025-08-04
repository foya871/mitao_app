import 'package:mitao_app/views/mine/record/controllers/vip_record_controller.dart';
import 'package:get/get.dart';

class VipRecordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => VipRecordController(),
    );
  }
}
