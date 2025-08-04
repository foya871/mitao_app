/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-29 21:57:06
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-29 22:21:23
 * @FilePath: /mitao_app/lib/src/model/playlist/play_classify_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:mitao_app/model/pay/play_list_model.dart';

class PlayClassifyModel {
  int? classifyId;
  String? classifyName;
  List<PlayListModel>? playlists;
  String? title;

  PlayClassifyModel({classifyId, classifyName, playlists, title});

  PlayClassifyModel.fromJson(Map<String, dynamic> json) {
    classifyId = json['classifyId'];
    classifyName = json['classifyName'];
    if (json['playlists'] != null) {
      playlists = <PlayListModel>[];
      json['playlists'].forEach((v) {
        playlists!.add(PlayListModel.fromJson(v));
      });
    }
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['classifyId'] = classifyId;
    data['classifyName'] = classifyName;
    if (playlists != null) {
      data['playlists'] = playlists!.map((v) => v).toList();
    }
    data['title'] = title;
    return data;
  }
}

class Playlists {
  int? classifyId;
  String? coverImg;
  int? playlistId;
  String? playlistName;
  int? videoNum;

  Playlists({classifyId, coverImg, playlistId, playlistName, videoNum});

  Playlists.fromJson(Map<String, dynamic> json) {
    classifyId = json['classifyId'];
    coverImg = json['coverImg'];
    playlistId = json['playlistId'];
    playlistName = json['playlistName'];
    videoNum = json['videoNum'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['classifyId'] = classifyId;
    data['coverImg'] = coverImg;
    data['playlistId'] = playlistId;
    data['playlistName'] = playlistName;
    data['videoNum'] = videoNum;
    return data;
  }
}
