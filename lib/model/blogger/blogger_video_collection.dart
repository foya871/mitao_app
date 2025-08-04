import 'package:json2dart_safe/json2dart.dart';

class BloggerVideoCollectionModel {
  int classifyId;
  int collectionId;
  String collectionName;
  String coverImg;
  String createdAt;
  int mark;
  int sortNum;
  bool status;
  String updatedAt;
  int userId;
  int videoNum;

  BloggerVideoCollectionModel.empty() : this.fromJson({});

  BloggerVideoCollectionModel.fromJson(Map<String, dynamic> json)
      : classifyId = json.asInt('classifyId'),
        collectionId = json.asInt('collectionId'),
        collectionName = json.asString('collectionName'),
        coverImg = json.asString('coverImg'),
        createdAt = json.asString('createdAt'),
        mark = json.asInt('mark'),
        sortNum = json.asInt('sortNum'),
        status = json.asBool('status'),
        updatedAt = json.asString('updatedAt'),
        userId = json.asInt('userId'),
        videoNum = json.asInt('videoNum');

  static dynamic toBean(dynamic json) =>
      BloggerVideoCollectionModel.fromJson(json);
}
