import 'package:json2dart_safe/json2dart.dart';

class VideoPlaylistModel {
  final String coverImg;
  final int fakeWatchNum;
  final int playlistId;
  final String playlistName;
  final int sortNum;
  final int userId;
  final int videoNum;

  VideoPlaylistModel.fromJson(Map<String, dynamic> json)
      : coverImg = json.asString('coverImg'),
        fakeWatchNum = json.asInt('fakeWatchNum'),
        playlistId = json.asInt('playlistId'),
        playlistName = json.asString('playlistName'),
        sortNum = json.asInt('sortNum'),
        userId = json.asInt('userId'),
        videoNum = json.asInt('videoNum');
}

class VideoPlaylistInfoModel {
  final int commentNum;
  final String coverImg;
  final int fakeWatchNum;
  bool favorite;
  bool like;
  final String logo;
  final String nickName;
  final int playlistId;
  final String playlistName;
  final int userId;
  final int videoNum;
  final int workNum;

  VideoPlaylistInfoModel.empty() : this.fromJson({});

  VideoPlaylistInfoModel.fromJson(Map<String, dynamic> json)
      : commentNum = json.asInt('commentNum'),
        coverImg = json.asString('coverImg'),
        fakeWatchNum = json.asInt('fakeWatchNum'),
        favorite = json.asBool('favorite'),
        like = json.asBool('like'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        playlistId = json.asInt('playlistId'),
        playlistName = json.asString('playlistName'),
        userId = json.asInt('userId'),
        videoNum = json.asInt('videoNum'),
        workNum = json.asInt('workNum');
}
