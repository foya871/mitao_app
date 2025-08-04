import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/community_topic_model.dart';

class TopicDetailPageController extends GetxController {
  var communityTopic = CommunityTopicModel.fromJson({});
  var topic = '';

  Future getTopicInfo(String topic) async {
    try {
      final result = await httpInstance.get<CommunityTopicModel>(
          url: 'topic/info',
          queryMap: {
            'name': topic,
          },
          complete: CommunityTopicModel.fromJson);
      if (result is CommunityTopicModel) {
        communityTopic = result;
        update();
      }
    } catch (_) {}
  }

  Future subscribeTopicOrNot() async {
    try {
      final response = await httpInstance.post(
        url: (communityTopic.subscribe ?? false)
            ? 'topic/cancel/subscribe'
            : 'topic/subscribe',
        body: {
          'id': communityTopic.id,
        },
      );
      if (response != null) {
        communityTopic.subscribe = !(communityTopic.subscribe ?? false);
      }
      update();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void resetData() {
    if (Get.parameters.isNotEmpty) {
      topic = Get.parameters['name'] ?? '';
      getTopicInfo(topic);
    }
  }
}
