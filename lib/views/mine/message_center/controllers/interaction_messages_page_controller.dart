import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/mine/message_conter_model.dart';

class InteractionMessagesPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  RxList<MessageConterModel> interactiveMessages = <MessageConterModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  initDatas() {
    getInteractiveMessages();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getInteractiveMessages();
  }

  Future<IndicatorResult> getInteractiveMessages() async {
    try {
      final response = await httpInstance.get(
          url: 'information/user/notice',
          queryMap: {
            'informationType': 4,
            'page': page,
            'pageSize': 20,
          },
          complete: MessageConterModel.fromJson);
      if (response != null) {
        interactiveMessages.addAll(response);
        return IndicatorResult.success;
      }
      return IndicatorResult.noMore;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
