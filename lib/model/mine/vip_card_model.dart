/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 16:40:39
 * @LastEditTime: 2024-10-12 11:08:31
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/model/mine/vip_card_model.dart
 */

import 'package:mitao_app/model/mine/vip_privilege_model.dart';
import 'package:mitao_app/model/pay/recharge_pay_type_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class VipCardModel {
  int? cardId; //会员卡ID
  String? cardName; //名称
  int? vipNumber; //vip 天数
  double? disPrice; //折扣价
  double? price; //原价
  String? desc; //会员卡描述
  int? cardType; //会员卡类型 (0-普通用户; 1-体验卡; 2-浅网会员; 5-萝莉岛会员; 8-至尊会员)
  bool? isDeduct; //是否限时折扣： true:是 false: 否,默认false
  bool? isNewUserDeduct; //是否新用户限时折扣： true:是 false: 否,默认false
  String? startDate; //折扣开始时间
  String? expiredDate; //折扣结束时间
  int? expiredTime; //过期倒计时
  int? giveGold; //赠送金币数
  bool? isActivity; //是否是活动专用卡
  String? activityImg; //活动专用卡片图
  List<VipPrivilegeModel>? privilege;
  List<RechargePayTypeModel>? types;
  bool? isSelected;

  VipCardModel(
      {this.cardId,
      this.cardName,
      this.vipNumber,
      this.disPrice,
      this.price,
      this.desc,
      this.cardType,
      this.isDeduct,
      this.isNewUserDeduct,
      this.startDate,
      this.expiredDate,
      this.expiredTime,
      this.giveGold,
      this.isActivity,
      this.activityImg,
      this.privilege,
      this.types,
      this.isSelected});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cardId', cardId)
      ..put('cardName', cardName)
      ..put('vipNumber', vipNumber)
      ..put('disPrice', disPrice)
      ..put('price', price)
      ..put('desc', desc)
      ..put('cardType', cardType)
      ..put('isDeduct', isDeduct)
      ..put('isNewUserDeduct', isNewUserDeduct)
      ..put('isNewUserDeduct', isNewUserDeduct)
      ..put('startDate', startDate)
      ..put('expiredDate', expiredDate)
      ..put('expiredTime', expiredTime)
      ..put('giveGold', giveGold)
      ..put('isActivity', isActivity)
      ..put('activityImg', activityImg)
      ..put('isSelected', isSelected)
      ..put('privilege', privilege?.map((v) => v.toJson()).toList())
      ..put('types', types?.map((v) => v.toJson()).toList());
  }

  VipCardModel.fromJson(Map<String, dynamic> json) {
    cardId = json.asInt('cardId');
    cardName = json.asString('cardName');
    vipNumber = json.asInt('vipNumber');
    disPrice = json.asDouble('disPrice');
    price = json.asDouble('price');
    desc = json.asString('desc');
    cardType = json.asInt('cardType');
    isDeduct = json.asBool('isDeduct');
    isNewUserDeduct = json.asBool('isNewUserDeduct');
    startDate = json.asString('startDate');
    expiredDate = json.asString('expiredDate');
    expiredTime = json.asInt('expiredTime');
    giveGold = json.asInt('giveGold');
    isActivity = json.asBool('isActivity');
    activityImg = json.asString('activityImg');
    isSelected = json.asBool('isSelected');
    privilege = json.asList<VipPrivilegeModel>(
      'privilege',
      VipPrivilegeModel.toBean,
    );
    types = json.asList<RechargePayTypeModel>(
      'types',
      RechargePayTypeModel.toBean,
    );
  }
}
