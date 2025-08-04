import 'package:json2dart_safe/json2dart.dart';

class NovelHotTagModel {
  String? createdAt;
  int? hotType;
  String? hotWordName;
  String? id;
  int? sortNum;
  int? tagId;
  String? updatedAt;

  NovelHotTagModel({
    this.createdAt,
    this.hotType,
    this.hotWordName,
    this.id,
    this.sortNum,
    this.tagId,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('createdAt', this.createdAt)
      ..put('hotType', this.hotType)
      ..put('hotWordName', this.hotWordName)
      ..put('id', this.id)
      ..put('sortNum', this.sortNum)
      ..put('tagId', this.tagId)
      ..put('updatedAt', this.updatedAt);
  }

  NovelHotTagModel.fromJson(Map<String, dynamic> json) {
    this.createdAt = json.asString('createdAt');
    this.hotType = json.asInt('hotType');
    this.hotWordName = json.asString('hotWordName');
    this.id = json.asString('id');
    this.sortNum = json.asInt('sortNum');
    this.tagId = json.asInt('tagId');
    this.updatedAt = json.asString('updatedAt');
  }

  static NovelHotTagModel toBean(Map<String, dynamic> json) =>
      NovelHotTagModel.fromJson(json);
}
