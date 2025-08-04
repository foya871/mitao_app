import 'package:json2dart_safe/json2dart.dart';

import '../utils/enum.dart';
import 'blogger/blogger_video_collection.dart';
import 'content_model.dart';
import 'episode/episode_models.dart';
import 'video_base_model.dart';

// 频道
class StationModel {
  final int stationId;
  final String stationName;
  final StationType type;
  final int typeMark;
  final int jumpClassifyId;
  final List<ContentBaseModel> contentList;
  final List<VideoBaseModel> videoList;
  final List<EpisodeVideoModel> episodeVideos;
  final List<BloggerVideoCollectionModel> videoCollection;

  StationModel.empty() : this.fromJson({});

  bool get isEmpty => stationId == 0;
  int get pageSize => StationTypeEnum.pageSize(type);

  bool get isInterestTag => StationTypeEnum.isInterestTag(type);
  bool get isEpisodeVideo => StationTypeEnum.isEpisodeVideo(type);
  bool get isVideoCollection => StationTypeEnum.isVideoCollection(type);
  bool get isContentAvPortrait => StationTypeEnum.isContentAvPortrait(type);
  bool get isContentWhPortrait => StationTypeEnum.isContentWhPortrait(type);
  bool get isRank => StationTypeEnum.isRank(type);
  bool get isDouYinVertical => StationTypeEnum.isDouYinVertical(type);
  StationDetailStyle get detailStyle => StationTypeEnum.getDetailStyle(type);

  StationModel.fromJson(Map<String, dynamic> json)
      : stationId = json.asInt('stationId'),
        stationName = json.asString('stationName'),
        type = json.asInt('type', StationTypeEnum.none),
        typeMark = json.asInt('typeMark'),
        jumpClassifyId = json.asInt('jumpClassifyId'),
        contentList = json.asList<ContentBaseModel>(
                'contentList', ContentBaseModel.toBean) ??
            [],
        videoList =
            json.asList<VideoBaseModel>('videoList', VideoBaseModel.toBean) ??
                [],
        episodeVideos = json.asList<EpisodeVideoModel>(
                'episodeVideos', EpisodeVideoModel.toBean) ??
            [],
        videoCollection = json.asList<BloggerVideoCollectionModel>(
                'videoCollection', BloggerVideoCollectionModel.toBean) ??
            [];

  static dynamic toBean(dynamic json) => StationModel.fromJson(json);
}
