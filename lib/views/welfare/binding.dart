import 'package:get/get.dart';

import 'controller.dart';

class WelfareBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WelfareController());
  }
}
