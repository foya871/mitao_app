import 'package:mitao_app/views/mine/record/controllers/share_record_controller.dart';
import 'package:get/get.dart';

class ShareRecordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ShareRecordController(),
    );
  }
}
