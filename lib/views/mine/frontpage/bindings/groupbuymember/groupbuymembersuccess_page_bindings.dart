import 'package:get/get.dart';
import 'package:mitao_app/views/mine/frontpage/controller/group_members_success_controller.dart';
import '../../controller/group_members_controller.dart';

class GeoupBuyMemberSuccessPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GroupMembersSuccessController());
  }
}
