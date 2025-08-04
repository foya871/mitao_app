import 'package:get/get.dart';
import '../../controller/group_members_controller.dart';

class GeoupBuyMemberPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GroupMembersController());
  }
}
