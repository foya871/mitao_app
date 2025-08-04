import 'package:json2dart_safe/json2dart.dart';

import '../utils/enum.dart';
import 'video_actress_model.dart';

class ContentPortraitModel {
  int contentId;
  String contentName;
  String headImg;

  ContentPortraitModel.fromJson(Map<String, dynamic> json)
      : contentId = json.asInt('contentId'),
        contentName = json.asString('contentName'),
        headImg = json.asString('headImg');

  static dynamic toBean(dynamic json) => ContentPortraitModel.fromJson(json);
}

// 内容号(女优+网黄)
class ContentHotModel extends ContentPortraitModel {
  int fakeBuNum;
  int fakePlayNum;
  String info;
  int videoNum;

  bool get isEmpty => contentId == 0;

  ContentHotModel.fromJson(super.json)
      : fakeBuNum = json.asInt('fakeBuNum'),
        fakePlayNum = json.asInt('fakePlayNum'),
        info = json.asString('info'),
        videoNum = json.asInt('videoNum'),
        super.fromJson();

  static dynamic toBean(dynamic json) => ContentHotModel.fromJson(json);
}

class ContentBaseModel extends ContentHotModel {
  List<VideoActressModel> videos;

  ContentBaseModel.fromJson(super.json)
      : videos = json.asList<VideoActressModel>(
                'videos', VideoActressModel.toBean) ??
            [],
        super.fromJson();

  static dynamic toBean(dynamic json) => ContentBaseModel.fromJson(json);
}

class ContentDetailModel extends ContentBaseModel {
  bool isAttention;
  final String selfImg;
  final ContentActressType type;

  ContentDetailModel.empty() : this.fromJson({});

  ContentDetailModel.fromJson(super.json)
      : isAttention = json.asBool('isAttention'),
        selfImg = json.asString('selfImg'),
        type = json.asInt('type', ContentTypeActressEnum.none),
        super.fromJson();
}

// 网黄Classify
class PornographyListResp {
  final List<ContentPortraitModel> contentList;
  final List<ContentBaseModel> contentVideoList;

  PornographyListResp.fromJson(Map<String, dynamic> json)
      : contentList =
            json.asList('contentList', ContentPortraitModel.toBean) ?? [],
        contentVideoList =
            json.asList('contentVideoList', ContentBaseModel.toBean) ?? [];
}

// 前端构造
class ContentActressPortraitBlockModel {
  final String title;
  List<ContentPortraitModel> portraitList;

  ContentActressPortraitBlockModel({
    required this.title,
    required this.portraitList,
  });
}

// 前端构造
enum ContentActressStationType { video5, portraitBlock }

// 前端构造
class ContentActressStationModel {
  final ContentBaseModel? content;
  final ContentActressPortraitBlockModel? portraitBlock;
  final ContentActressStationType type;
  ContentActressStationModel(this.type, {this.content, this.portraitBlock});
}
