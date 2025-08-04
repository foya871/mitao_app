import 'package:get/get.dart';
import 'package:mitao_app/views/anime/controllers/anime_episode_page_controller.dart';

class AnimeEpisodePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AnimeEpisodePageController());
  }
}
