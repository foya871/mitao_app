import 'package:json2dart_safe/json2dart.dart';
import 'package:mitao_app/model/adult_game_model/adult_game_model.dart';
import 'package:mitao_app/model/comics/comics_base.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/model/community/community_topic_model.dart';
import 'package:mitao_app/model/novel/novel_model.dart';
import 'package:mitao_app/model/video_base_model.dart';

import 'search_topic_model.dart';
import 'search_user_model.dart';

class SearchResModel {
  List<AdultGameModel>? adultGameList;
  List<ComicsBaseModel>? comicsList;
  String? domain;
  List<CommunityModel>? dynamicList;
  List<NovelModel>? factionList;
  List<VideoBaseModel>? videoList;
  List<SearchUserModel>? userList;

  ///圈子
  List<SearchTopicModel>? topicList;

  SearchResModel({
    this.adultGameList,
    this.comicsList,
    this.domain,
    this.dynamicList,
    this.factionList,
    this.videoList,
    this.topicList,
    this.userList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('adultGameList', adultGameList?.map((v) => v.toJson()).toList())
      ..put('comicsList', comicsList?.map((v) => v.toJson()).toList())
      ..put('domain', domain)
      ..put('dynamicList', dynamicList?.map((v) => v.toJson()).toList())
      ..put('factionList', factionList?.map((v) => v.toJson()).toList())
      ..put('videoList', videoList?.map((v) => v.toJson()).toList())
      ..put('userList', userList?.map((v) => v.toJson()).toList())
      ..put('topicList', topicList?.map((v) => v.toJson()).toList());
  }

  SearchResModel.fromJson(Map<String, dynamic> json) {
    adultGameList = json.asList<AdultGameModel>('adultGameList',
        (v) => AdultGameModel.fromJson(Map<String, dynamic>.from(v)));
    comicsList = json.asList<ComicsBaseModel>('comicsList',
        (v) => ComicsBaseModel.fromJson(Map<String, dynamic>.from(v)));
    domain = json.asString('domain');
    dynamicList = json.asList<CommunityModel>('dynamicList',
        (v) => CommunityModel.fromJson(Map<String, dynamic>.from(v)));
    factionList = json.asList<NovelModel>('factionList',
        (v) => NovelModel.fromJson(Map<String, dynamic>.from(v)));
    videoList = json.asList<VideoBaseModel>('videoList',
        (v) => VideoBaseModel.fromJson(Map<String, dynamic>.from(v)));
    userList = json.asList<SearchUserModel>('userList',
        (v) => SearchUserModel.fromJson(Map<String, dynamic>.from(v)));
    topicList = json.asList<SearchTopicModel>('topicList',
        (v) => SearchTopicModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static SearchResModel toBean(Map<String, dynamic> json) =>
      SearchResModel.fromJson(json);
}

class AdultGameList {
  int? buyNum;
  String? cheatNum;
  int? cheatNumPrice;
  String? coverPicture;
  String? downUrl;
  List<int>? gameCollectionIds;
  int? gameId;
  String? gameIntroduction;
  String? gameVersion;
  String? gameName;
  List<int>? hostType;
  bool? isFavorite;
  bool? isLock;
  bool? isLockCheatNum;
  String? pcDownUrl;
  int? priceGold;
  List<String>? publicityList;
  String? tag;

  AdultGameList({
    this.buyNum,
    this.cheatNum,
    this.cheatNumPrice,
    this.coverPicture,
    this.downUrl,
    this.gameCollectionIds,
    this.gameId,
    this.gameIntroduction,
    this.gameVersion,
    this.gameName,
    this.hostType,
    this.isFavorite,
    this.isLock,
    this.isLockCheatNum,
    this.pcDownUrl,
    this.priceGold,
    this.publicityList,
    this.tag,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('buyNum', buyNum)
      ..put('cheatNum', cheatNum)
      ..put('cheatNumPrice', cheatNumPrice)
      ..put('coverPicture', coverPicture)
      ..put('downUrl', downUrl)
      ..put('gameCollectionIds', gameCollectionIds)
      ..put('gameId', gameId)
      ..put('gameIntroduction', gameIntroduction)
      ..put('gameVersion', gameVersion)
      ..put('gameName', gameName)
      ..put('hostType', hostType)
      ..put('isFavorite', isFavorite)
      ..put('isLock', isLock)
      ..put('isLockCheatNum', isLockCheatNum)
      ..put('pcDownUrl', pcDownUrl)
      ..put('priceGold', priceGold)
      ..put('publicityList', publicityList)
      ..put('tag', tag);
  }

  AdultGameList.fromJson(Map<String, dynamic> json) {
    buyNum = json.asInt('buyNum');
    cheatNum = json.asString('cheatNum');
    cheatNumPrice = json.asInt('cheatNumPrice');
    coverPicture = json.asString('coverPicture');
    downUrl = json.asString('downUrl');
    gameCollectionIds = json.asList<int>('gameCollectionIds', null);
    gameId = json.asInt('gameId');
    gameIntroduction = json.asString('gameIntroduction');
    gameVersion = json.asString('gameVersion');
    gameName = json.asString('gameName');
    hostType = json.asList<int>('hostType', null);
    isFavorite = json.asBool('isFavorite');
    isLock = json.asBool('isLock');
    isLockCheatNum = json.asBool('isLockCheatNum');
    pcDownUrl = json.asString('pcDownUrl');
    priceGold = json.asInt('priceGold');
    publicityList = json.asList<String>('publicityList', null);
    tag = json.asString('tag');
  }
}

class ChapterList {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  String? createdAt;
  int? fakeWatchTimes;

  ChapterList({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.createdAt,
    this.fakeWatchTimes,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('chapterId', chapterId)
      ..put('chapterNum', chapterNum)
      ..put('chapterTitle', chapterTitle)
      ..put('comicsId', comicsId)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('fakeWatchTimes', fakeWatchTimes);
  }

  ChapterList.fromJson(Map<String, dynamic> json) {
    chapterId = json.asInt('chapterId');
    chapterNum = json.asInt('chapterNum');
    chapterTitle = json.asString('chapterTitle');
    comicsId = json.asInt('comicsId');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
  }
}

class ClassList {
  int? classId;
  String? title;

  ClassList({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classId', classId)
      ..put('title', title);
  }

  ClassList.fromJson(Map<String, dynamic> json) {
    classId = json.asInt('classId');
    title = json.asString('title');
  }
}

class StationList {
  int? stationId;
  String? stationName;

  StationList({
    this.stationId,
    this.stationName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('stationId', stationId)
      ..put('stationName', stationName);
  }

  StationList.fromJson(Map<String, dynamic> json) {
    stationId = json.asInt('stationId');
    stationName = json.asString('stationName');
  }
}

class TagList {
  int? tagId;
  String? title;

  TagList({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('tagId', tagId)
      ..put('title', title);
  }

  TagList.fromJson(Map<String, dynamic> json) {
    tagId = json.asInt('tagId');
    title = json.asString('title');
  }
}

class ComicsList {
  String? authorName;
  String? backImg;
  List<ChapterList>? chapterList;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isBooking;
  bool? isEnd;
  bool? isLike;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  List<StationList>? stationList;
  List<TagList>? tagList;
  String? updatedAt;
  int? userId;

  ComicsList({
    this.authorName,
    this.backImg,
    this.chapterList,
    this.chapterNewNum,
    this.classList,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isBooking,
    this.isEnd,
    this.isLike,
    this.lastReadChapterId,
    this.logo,
    this.nickName,
    this.stationList,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authorName', authorName)
      ..put('backImg', backImg)
      ..put('chapterList', chapterList?.map((v) => v.toJson()).toList())
      ..put('chapterNewNum', chapterNewNum)
      ..put('classList', classList?.map((v) => v.toJson()).toList())
      ..put('comicsId', comicsId)
      ..put('comicsTitle', comicsTitle)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('domain', domain)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('info', info)
      ..put('isBooking', isBooking)
      ..put('isEnd', isEnd)
      ..put('isLike', isLike)
      ..put('lastReadChapterId', lastReadChapterId)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('stationList', stationList?.map((v) => v.toJson()).toList())
      ..put('tagList', tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', updatedAt)
      ..put('userId', userId);
  }

  ComicsList.fromJson(Map<String, dynamic> json) {
    authorName = json.asString('authorName');
    backImg = json.asString('backImg');
    chapterList = json.asList<ChapterList>('chapterList',
        (v) => ChapterList.fromJson(Map<String, dynamic>.from(v)));
    chapterNewNum = json.asInt('chapterNewNum');
    classList = json.asList<ClassList>(
        'classList', (v) => ClassList.fromJson(Map<String, dynamic>.from(v)));
    comicsId = json.asInt('comicsId');
    comicsTitle = json.asString('comicsTitle');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    domain = json.asString('domain');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    info = json.asString('info');
    isBooking = json.asBool('isBooking');
    isEnd = json.asBool('isEnd');
    isLike = json.asBool('isLike');
    lastReadChapterId = json.asInt('lastReadChapterId');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    stationList = json.asList<StationList>('stationList',
        (v) => StationList.fromJson(Map<String, dynamic>.from(v)));
    tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(Map<String, dynamic>.from(v)));
    updatedAt = json.asString('updatedAt');
    userId = json.asInt('userId');
  }
}

class CdnRes {
  String? id;
  String? line;
  int? mark;

  CdnRes({
    this.id,
    this.line,
    this.mark,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('line', line)
      ..put('mark', mark);
  }

  CdnRes.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    line = json.asString('line');
    mark = json.asInt('mark');
  }

  static dynamic toBean(dynamic json) => CdnRes.fromJson(json);
}

class Video {
  String? authKey;
  CdnRes? cdnRes;
  String? coverImg;
  int? height;
  String? id;
  int? playTime;
  String? resourceTitle;
  String? title;
  String? videoUrl;
  int? width;

  Video({
    this.authKey,
    this.cdnRes,
    this.coverImg,
    this.height,
    this.id,
    this.playTime,
    this.resourceTitle,
    this.title,
    this.videoUrl,
    this.width,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authKey', authKey)
      ..put('cdnRes', cdnRes?.toJson())
      ..put('coverImg', coverImg)
      ..put('height', height)
      ..put('id', id)
      ..put('playTime', playTime)
      ..put('resourceTitle', resourceTitle)
      ..put('title', title)
      ..put('videoUrl', videoUrl)
      ..put('width', width);
  }

  Video.fromJson(Map<String, dynamic> json) {
    authKey = json.asString('authKey');
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRes.fromJson(Map<String, dynamic>.from(v)));
    coverImg = json.asString('coverImg');
    height = json.asInt('height');
    id = json.asString('id');
    playTime = json.asInt('playTime');
    resourceTitle = json.asString('resourceTitle');
    title = json.asString('title');
    videoUrl = json.asString('videoUrl');
    width = json.asInt('width');
  }
}

class DynamicList {
  int? bu;
  String? checkAt;
  int? commentNum;
  String? contentText;
  int? dynamicId;
  int? dynamicMark;
  int? dynamicType;
  int? fakeFavorites;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? gender;
  List<String>? images;
  int? interactive;
  bool? isAttention;
  bool? isFavorite;
  bool? isLike;
  bool? isRecommend;
  String? logo;
  String? nickName;
  String? notPass;
  int? price;
  int? realFavorites;
  int? realLikes;
  int? realWatchTimes;
  int? status;
  String? title;
  bool? topDynamic;
  String? topic;
  int? userId;
  Video? video;
  int? vipType;

  DynamicList({
    this.bu,
    this.checkAt,
    this.commentNum,
    this.contentText,
    this.dynamicId,
    this.dynamicMark,
    this.dynamicType,
    this.fakeFavorites,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.gender,
    this.images,
    this.interactive,
    this.isAttention,
    this.isFavorite,
    this.isLike,
    this.isRecommend,
    this.logo,
    this.nickName,
    this.notPass,
    this.price,
    this.realFavorites,
    this.realLikes,
    this.realWatchTimes,
    this.status,
    this.title,
    this.topDynamic,
    this.topic,
    this.userId,
    this.video,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('bu', bu)
      ..put('checkAt', checkAt)
      ..put('commentNum', commentNum)
      ..put('contentText', contentText)
      ..put('dynamicId', dynamicId)
      ..put('dynamicMark', dynamicMark)
      ..put('dynamicType', dynamicType)
      ..put('fakeFavorites', fakeFavorites)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('gender', gender)
      ..put('images', images)
      ..put('interactive', interactive)
      ..put('isAttention', isAttention)
      ..put('isFavorite', isFavorite)
      ..put('isLike', isLike)
      ..put('isRecommend', isRecommend)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('notPass', notPass)
      ..put('price', price)
      ..put('realFavorites', realFavorites)
      ..put('realLikes', realLikes)
      ..put('realWatchTimes', realWatchTimes)
      ..put('status', status)
      ..put('title', title)
      ..put('topDynamic', topDynamic)
      ..put('topic', topic)
      ..put('userId', userId)
      ..put('video', video?.toJson())
      ..put('vipType', vipType);
  }

  DynamicList.fromJson(Map<String, dynamic> json) {
    bu = json.asInt('bu');
    checkAt = json.asString('checkAt');
    commentNum = json.asInt('commentNum');
    contentText = json.asString('contentText');
    dynamicId = json.asInt('dynamicId');
    dynamicMark = json.asInt('dynamicMark');
    dynamicType = json.asInt('dynamicType');
    fakeFavorites = json.asInt('fakeFavorites');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    gender = json.asInt('gender');
    images = json.asList<String>('images', null);
    interactive = json.asInt('interactive');
    isAttention = json.asBool('isAttention');
    isFavorite = json.asBool('isFavorite');
    isLike = json.asBool('isLike');
    isRecommend = json.asBool('isRecommend');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    notPass = json.asString('notPass');
    price = json.asInt('price');
    realFavorites = json.asInt('realFavorites');
    realLikes = json.asInt('realLikes');
    realWatchTimes = json.asInt('realWatchTimes');
    status = json.asInt('status');
    title = json.asString('title');
    topDynamic = json.asBool('topDynamic');
    topic = json.asString('topic');
    userId = json.asInt('userId');
    video = json.asBean(
        'video', (v) => Video.fromJson(Map<String, dynamic>.from(v)));
    vipType = json.asInt('vipType');
  }
}

class TagListx {
  int? tagId;
  String? title;

  TagListx({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('tagId', tagId)
      ..put('title', title);
  }

  TagListx.fromJson(Map<String, dynamic> json) {
    tagId = json.asInt('tagId');
    title = json.asString('title');
  }
}

class FactionList {
  int? chapterNewNum;
  String? coverImg;
  bool? end;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? fictionId;
  int? fictionSpace;
  String? fictionTitle;
  String? info;
  List<TagList>? tagList;
  String? updatedAt;

  FactionList({
    this.chapterNewNum,
    this.coverImg,
    this.end,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.fictionId,
    this.fictionSpace,
    this.fictionTitle,
    this.info,
    this.tagList,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('chapterNewNum', chapterNewNum)
      ..put('coverImg', coverImg)
      ..put('end', end)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('fictionId', fictionId)
      ..put('fictionSpace', fictionSpace)
      ..put('fictionTitle', fictionTitle)
      ..put('info', info)
      ..put('tagList', tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', updatedAt);
  }

  FactionList.fromJson(Map<String, dynamic> json) {
    chapterNewNum = json.asInt('chapterNewNum');
    coverImg = json.asString('coverImg');
    end = json.asBool('end');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    fictionId = json.asInt('fictionId');
    fictionSpace = json.asInt('fictionSpace');
    fictionTitle = json.asString('fictionTitle');
    info = json.asString('info');
    tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(Map<String, dynamic>.from(v)));
    updatedAt = json.asString('updatedAt');
  }
}

class VideoList {
  List<String>? coverImg;
  int? coverImgMark;
  String? createdAt;
  int? fakeWatchNum;
  int? playTime;
  int? price;
  String? reviewDate;
  String? title;
  List<String>? verticalImg;
  int? videoId;
  int? videoMark;
  int? videoType;

  VideoList({
    this.coverImg,
    this.coverImgMark,
    this.createdAt,
    this.fakeWatchNum,
    this.playTime,
    this.price,
    this.reviewDate,
    this.title,
    this.verticalImg,
    this.videoId,
    this.videoMark,
    this.videoType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('coverImg', coverImg)
      ..put('coverImgMark', coverImgMark)
      ..put('createdAt', createdAt)
      ..put('fakeWatchNum', fakeWatchNum)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('reviewDate', reviewDate)
      ..put('title', title)
      ..put('verticalImg', verticalImg)
      ..put('videoId', videoId)
      ..put('videoMark', videoMark)
      ..put('videoType', videoType);
  }

  VideoList.fromJson(Map<String, dynamic> json) {
    coverImg = json.asList<String>('coverImg', null);
    coverImgMark = json.asInt('coverImgMark');
    createdAt = json.asString('createdAt');
    fakeWatchNum = json.asInt('fakeWatchNum');
    playTime = json.asInt('playTime');
    price = json.asInt('price');
    reviewDate = json.asString('reviewDate');
    title = json.asString('title');
    verticalImg = json.asList<String>('verticalImg', null);
    videoId = json.asInt('videoId');
    videoMark = json.asInt('videoMark');
    videoType = json.asInt('videoType');
  }
}
