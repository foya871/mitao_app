import 'package:get/get.dart';
import 'package:mitao_app/views/engagement/controllers/engagement_station_more_page_controller.dart';

class EngagementStationMorePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EngagementStationMorePageController());
  }
}
