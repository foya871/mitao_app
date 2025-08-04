import 'package:mitao_app/views/mine/favorite/controllers/favorite_page_controller.dart';
import 'package:get/get.dart';

class FavoritePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => FavoritePageController(),
    );
  }
}
