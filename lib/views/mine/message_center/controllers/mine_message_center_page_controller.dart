import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/mine/message_conter_model.dart';
import 'package:mitao_app/model/mine/system_notice_model.dart';
import 'package:mitao_app/utils/logger.dart';

class MineMessageCenterPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  Rx<MessageConterModel> interactiveMessages = MessageConterModel().obs;
  Rx<MessageConterModel> newFollowerMessages = MessageConterModel().obs;
  Rx<SystemNoticeModel> systemMessagess = SystemNoticeModel().obs;

  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  initDatas() {
    getNotice(informationType: 4);
    getNotice(informationType: 5);
    getSystemNotice();
  }

  @override
  Future<IndicatorResult> onRefresh() {
    return initDatas();
  }

  //获取通知消息(4:互动消息  5粉丝)
  getNotice({required int informationType}) async {
    try {
      final response = await httpInstance.get(
          url: 'information/user/notice',
          queryMap: {
            'informationType': informationType,
            'page': page,
            'pageSize': 1,
          },
          complete: MessageConterModel.fromJson);
      if (response != null) {
        if (informationType == 4) {
          interactiveMessages.value = response.first;
        } else {
          logger.d(response.length);
          newFollowerMessages.value = response.first;
        }
      }
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  //获取系统消息
  getSystemNotice() async {
    try {
      final response = await httpInstance.get(
          url: 'information/sys/notice',
          queryMap: {
            'page': page,
            'pageSize': 1,
          },
          complete: SystemNoticeModel.fromJson);
      if (response != null) {
        systemMessagess.value = response.first;
      }
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
