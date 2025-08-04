import 'package:json2dart_safe/json2dart.dart';

class SearchTopicModel{
  String? id;
  String? introduction;
  String? logo;
  String? name;
  int? participate;
  int? postNum;
  bool? subscribe;

  SearchTopicModel({this.id,this.introduction,this.logo,this.name,this.participate,this.postNum,this.subscribe,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id',this.id)
      ..put('introduction',this.introduction)
      ..put('logo',this.logo)
      ..put('name',this.name)
      ..put('participate',this.participate)
      ..put('postNum',this.postNum)
      ..put('subscribe',this.subscribe);
  }

SearchTopicModel.fromJson(Map<String, dynamic> json) {
    this.id=json.asString('id');
    this.introduction=json.asString('introduction');
    this.logo=json.asString('logo');
    this.name=json.asString('name');
    this.participate=json.asInt('participate');
    this.postNum=json.asInt('postNum');
    this.subscribe=json.asBool('subscribe');
  }

static SearchTopicModel toBean(Map<String, dynamic> json) => SearchTopicModel.fromJson(json);
}