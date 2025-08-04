import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

/// tab分类
class ClassifyModel {
  final bool appShow;
  final int classifyId;
  // final String id;
  final String classifyTitle;
  final bool isVague; // 蒙层
  final ClassifyMark mark;
  final int sortNum;
  final HomeClassifyType type;
  final ClassifyVideoType videoType;
  final bool brushMark; // 是否显示猜你喜欢

  bool get inHome => mark == ClassifyMarkEnum.home;
  bool get inAnime => mark == ClassifyMarkEnum.anime;

  ClassifyModel.fromJson(Map<String, dynamic> json)
      : appShow = json.asBool('appShow'),
        classifyId = json.asInt('classifyId'),
        classifyTitle = json.asString('classifyTitle'),
        isVague = json.asBool('isVague'),
        mark = json.asInt('mark', ClassifyMarkEnum.none),
        sortNum = json.asInt('sortNum'),
        type = json.asInt('type', HomeClassifyTypeEnum.none),
        videoType = json.asInt('videoType', CliassifyVideoTypeEnum.none),
        brushMark = json.asBool('brushMark');
}
