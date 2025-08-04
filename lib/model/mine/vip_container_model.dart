import 'package:mitao_app/model/mine/vip_card_model.dart';
import 'package:mitao_app/model/mine/vip_card_type_model.dart';
import 'package:mitao_app/model/mine/vip_gold_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class VipContainerModel {
  List<VipCardTypeModel>? vipCardTypeList;
  List<VipGoldModel>? goldVipList;

  VipContainerModel({this.vipCardTypeList});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('vipCardTypeList', vipCardTypeList?.map((v) => v.toJson()).toList())
      ..put('goldVipList', goldVipList?.map((v) => v.toJson()).toList());
  }

  VipContainerModel.fromJson(Map<String, dynamic> json) {
    vipCardTypeList = json.asList<VipCardTypeModel>('vipCardTypeList',
        (v) => VipCardTypeModel.fromJson(Map<String, dynamic>.from(v)));
    goldVipList = json.asList<VipGoldModel>('goldVipList',
        (v) => VipGoldModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static VipContainerModel toBean(Map<String, dynamic> json) {
    return VipContainerModel.fromJson(json);
  }
}
