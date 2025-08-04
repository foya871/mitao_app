import 'package:json2dart_safe/json2dart.dart';

class CommunityClassifyModel {
  String? id;
  String? name;
  int? type; //类型 1-抖音，2-成人资讯，3-写真，4-外围，5-楼凤

  CommunityClassifyModel.recommend()
      : id = '001',
        name = '推荐',
        type = 10001;
  CommunityClassifyModel.followed()
      : id = '000',
        name = '关注',
        type = 10000;

  CommunityClassifyModel({this.id, this.name, this.type});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('name', name)
      ..put('type', type);
  }

  CommunityClassifyModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    name = json.asString('name');
    type = json.asInt('type');
  }

  static CommunityClassifyModel toBean(dynamic json) =>
      CommunityClassifyModel.fromJson(json);
}
