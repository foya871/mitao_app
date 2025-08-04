import 'recharge_pay_type_model.dart';
import '../../views/storage_service.dart';
import '../../utils/enum.dart';
import 'package:get/get.dart';

const _source = 0;

class RechargeRequestModel {
  final String money; //充值金额
  final int nums; //数量
  final PurType purType; //购买类型 (1-常规充值; 2-购买VIP; 3-购买金币; 4-购买门票; 5-购买AI_VIP会员)
  final RechType rechType; //支付类型 (0-余额; 1-支付宝; 2-微信; 3-云闪付)
  final int source; //来源：0-平台
  final int targetId;

  Map<String, dynamic> toJson([bool addDeviceId = true]) {
    final json = {
      'money': money,
      'nums': nums,
      'purType': purType,
      'rechType': rechType,
      'source': source,
      'targetId': targetId,
    };
    if (addDeviceId) {
      json['deviceId'] = Get.find<StorageService>().deviceId ?? '';
    }
    return json;
  }

  RechargeRequestModel.gold({
    required this.money,
    required RechargePayTypeModel payType,
    required int goldId,
  })  : nums = 1,
        purType = PurTypeEnum.gold,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = goldId;

  RechargeRequestModel.vip({
    required this.money,
    required RechargePayTypeModel payType,
    required int cardId,
  })  : nums = 1,
        purType = PurTypeEnum.vip,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = cardId;

  RechargeRequestModel.ticket({
    required this.money,
    required RechargePayTypeModel payType,
    required int ticketId,
  })  : nums = 1,
        purType = PurTypeEnum.ticket,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = ticketId;

  RechargeRequestModel.aiVip({
    required this.money,
    required RechargePayTypeModel payType,
    required int aiCardId,
  })  : nums = 1,
        purType = PurTypeEnum.aiVip,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = aiCardId;

  RechargeRequestModel.groupBuying({
    required this.money,
    required RechargePayTypeModel payType,
    required int ticketId,
  })  : nums = 1,
        purType = PurTypeEnum.groupBuy,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = ticketId;
}
