import 'package:get/get.dart';
import 'package:mitao_app/views/community/controllers/info_promotion_detail_page_controller.dart';

class InfoPromotionDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InfoPromotionDetailPageController());
  }
}
