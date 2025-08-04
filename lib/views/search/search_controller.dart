/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 21:20:47
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-02 09:25:58
 * @FilePath: /mitao_app/lib/src/views/search/search_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/views/storage_service.dart';
import 'package:get/get.dart';

class SearchPageController extends GetxController {
  final service = Get.find<StorageService>();
  var history = [].obs;
  var keyWord = ''.obs;
  var nums = [0, 0, 0, 0].obs;
  void addHistory(String v) {
    keyWord.value = v;
    if (!history.contains(v)) {
      history.insert(0, v);
      service.setHistory(v);
    }
  }

  @override
  void onInit() {
    history.value = service.history;
    super.onInit();
  }

  void clearHistory() {
    history.value = [];
    service.deleteHistory();
  }

  void changeNums(List<int> v) {
    nums.value = v;
  }

  Future<IndicatorResult> follwers({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention',
        body: {
          'toUserId': toUserId,
        },
      );
      if (response != null) {}
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> follwersCancel({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention/cancel',
        body: {
          'toUserId': toUserId,
        },
      );
      if (response != null) {}
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> joinTopic({required String topicId}) async {
    try {
      final response = await httpInstance.post(
        url: 'topic/subscribe',
        body: {
          'id': topicId,
        },
      );
      if (response != null) {}
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> cancelTopic({required String topicId}) async {
    try {
      final response = await httpInstance.post(
        url: 'topic/cancel/subscribe',
        body: {
          'id': topicId,
        },
      );
      if (response != null) {}
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
