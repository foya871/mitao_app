import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/model/mine/group_members_model.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../components/easy_toast.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../http/api/api.dart';
import '../../../../http/service/api_service.dart';
import '../../../../model/pay/recharge_pay_type_model.dart';
import '../../../../model/pay/recharge_request_model.dart';
import '../../../../popups/select_pay_type_bottom_sheet.dart';
import '../../../../routes/routes.dart';
import '../../../user_service.dart';
import '../../../../utils/ad_jump.dart';
import 'package:universal_html/html.dart' show window;

const _pageSize = 20;

class GroupMembersController extends BaseRefreshController
    with BaseRefreshPageCounter {
  RxList<GroupMembersModel> list = <GroupMembersModel>[].obs;
  final us = Get.find<UserService>();
  var payUrl = ''.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<List<GroupMembersModel>?> getMembers() async {
    try {
      final response = await httpInstance.get(
          url: 'group/groupList',
          queryMap: {
            'page': page,
            'pageSize': _pageSize,
          },
          complete: GroupMembersModel.fromJson);
      return response ?? [];
    } catch (_) {
      return null;
    }
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await getMembers();
    if (resp == null) {
      return IndicatorResult.fail;
    }
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    final resp = await getMembers();
    if (resp == null) {
      return IndicatorResult.fail;
    }
    _addList(resp);
    if (resp.length < _pageSize) {
      return IndicatorResult.noMore;
    }
    return IndicatorResult.success;
  }

  void _setList(List<GroupMembersModel>? list) {
    this.list.clear();
    _addList(list);
  }

  void _addList(List<GroupMembersModel>? list) {
    if (null != list && list.isNotEmpty) {
      for (int i = 0; i < list.length; i++) {
        list[i].types?.add(RechargePayTypeModel.balance());
      }
      this.list.addAll(list);
    }
  }

  onSubmitGold(GroupMembersModel model) => DefaultSelectPayTypeBottomSheet(
        amount: model.groupPrice.toString(),
        payTypes: model.types!,
        onPay: (selected) async {
          if (selected.isBalance && us.assets.bala! < model.groupPrice!) {
            EasyToast.show('余额不足');
            return true;
          }
          var newWindow;
          if (kIsWeb && !selected.isBalance) {
            newWindow = window.open('', '_blank');
          }
          final result = await FutureLoadingDialog(
            Api.getRechargeUrl(
              RechargeRequestModel.groupBuying(
                money: model.groupPrice.toString(),
                payType: selected,
                ticketId: model.groupId!,
              ),
            ),
          ).show();
          if (result == null) {
            if (selected.isBalance) {
              EasyToast.show('购买成功');
              onRefresh();
              return true;
            }
            return true;
          }
          Get.toNamed(Routes.rechargehint);
          payUrl.value = result.url;
          if (kIsWeb && !selected.isBalance) {
            newWindow.location.href = result.url;
          } else {
            jumpExternalAddress(payUrl.value, null);
          }
          return true;
        },
      ).show();
}
