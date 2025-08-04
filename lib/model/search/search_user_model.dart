import 'package:json2dart_safe/json2dart.dart';

class SearchUserModel {
  int? age;
  bool? attention;
  int? bu;
  int? gender;
  String? logo;
  String? nickName;
  int? userId;
  int? workNum;

  SearchUserModel({
    this.age,
    this.attention,
    this.bu,
    this.gender,
    this.logo,
    this.nickName,
    this.userId,
    this.workNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('age', this.age)
      ..put('attention', this.attention)
      ..put('bu', this.bu)
      ..put('gender', this.gender)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('userId', this.userId)
      ..put('workNum', this.workNum);
  }

  SearchUserModel.fromJson(Map<String, dynamic> json) {
    this.age = json.asInt('age');
    this.attention = json.asBool('attention');
    this.bu = json.asInt('bu');
    this.gender = json.asInt('gender');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.userId = json.asInt('userId');
    this.workNum = json.asInt('workNum');
  }

  static SearchUserModel toBean(Map<String, dynamic> json) =>
      SearchUserModel.fromJson(json);
}
