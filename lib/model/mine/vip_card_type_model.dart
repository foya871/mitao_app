import 'package:json2dart_safe/json2dart.dart';
import 'package:mitao_app/model/mine/vip_card_model.dart';

class VipCardTypeModel {
  int? cardType;
  String? desc;
  String? img;
  String? name;
  List<VipCardModel>? vipCardList;

  VipCardTypeModel(
      {this.cardType, this.desc, this.img, this.name, this.vipCardList});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('cardType', this.cardType)
      ..put('desc', this.desc)
      ..put('img', this.img)
      ..put('name', this.name)
      ..put("vipCardList", vipCardList);
  }

  VipCardTypeModel.fromJson(Map<String, dynamic> json) {
    this.cardType = json.asInt('cardType');
    this.desc = json.asString('desc');
    this.img = json.asString('img');
    this.name = json.asString('name');
    this.vipCardList = json.asList<VipCardModel>('vipCardList',
        (v) => VipCardModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static VipCardTypeModel toBean(Map<String, dynamic> json) =>
      VipCardTypeModel.fromJson(json);
}
