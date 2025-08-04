import 'package:json2dart_safe/json2dart.dart';

class CommunityTopicModel {
  String? id; //话题id
  String? introduction; //话题简介
  String? logo; //话题头像
  String? name; //话题名
  int? participate; //参与人数
  List<String>? participateLogo; //参与人头像
  int? postNum; //话题动态数
  bool? subscribe; //是否订阅

  CommunityTopicModel.empty() : this.fromJson({});

  CommunityTopicModel(
      {this.id,
      this.introduction,
      this.logo,
      this.name,
      this.participate,
      this.participateLogo,
      this.subscribe,
      this.postNum});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('introduction', introduction)
      ..put('logo', logo)
      ..put('name', name)
      ..put('participate', participate)
      ..put('participateLogo', participateLogo)
      ..put('subscribe', subscribe)
      ..put('postNum', postNum);
  }

  CommunityTopicModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    introduction = json.asString('introduction');
    logo = json.asString('logo');
    name = json.asString('name');
    participate = json.asInt('participate');
    participateLogo = json.asList<String>('participateLogo');
    postNum = json.asInt('postNum');
    subscribe = json.asBool('subscribe');
  }

  static CommunityTopicModel toBean(dynamic json) =>
      CommunityTopicModel.fromJson(json);
}
