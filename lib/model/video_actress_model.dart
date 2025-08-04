import 'package:json2dart_safe/json2dart.dart';

import '../utils/enum.dart';

class VideoActressModel {
  List<String> coverImg;
  int fakeWatchNum;
  CoverImgMark coverImgMark;
  int playTime;
  double price;
  String title;
  int videoId;
  VideoTypeEnum videoType;

  String get cover => coverImg.firstOrNull ?? '';

  VideoActressModel.fromJson(Map<String, dynamic> json)
      : coverImg = json.asList<String>('coverImg') ?? [],
        fakeWatchNum = json.asInt('fakeWatchNum'),
        coverImgMark = json.asInt('coverImgMark', CoverImgMarkEnum.none),
        playTime = json.asInt('playTime'),
        price = json.asDouble('price'),
        title = json.asString('title'),
        videoId = json.asInt('videoId'),
        videoType = json.asInt('videoType');

  static dynamic toBean(dynamic json) => VideoActressModel.fromJson(json);
}
