/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:24:29
 * @LastEditTime: 2024-10-16 19:13:06
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /mitao_app/lib/src/model/user/user_info_model.dart
 */
import 'package:hive/hive.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

@HiveType(typeId: 12)
class UserInfo extends HiveObject {
  String? account;
  int? adultGameFreeNum;
  int? aiNum;
  String? area;
  bool? attentionHe;
  String? bgImg;
  String? bgImgReview;
  int? bgImgStatus;
  bool? bindAccount;
  bool? blogger;
  int? bu;
  String? bust;
  String? cityName;
  String? expiredAIVip;
  String? expiredGold;
  String? expiredVip;
  int? favoritesNum;
  bool? forbiddenWord;
  String? freeVip;
  int? freeWatches;
  bool? gameVip;
  int? gender;
  int? goldWatchNum;
  String? imgDomain;
  String? inviteCode;
  int? inviteUserNum;
  int? level;
  int? likedNum;

////登陆状态 1-登陆中 2-已退出
  int? loginStatus;
  String? logo;
  String? mobile;
  String? nickName;
  String? label;
  int? noticeNotReadNum;
  String? personSign;
  int? playNum;
  String? proxyCode;
  int? proxyGrade;
  bool? recharge;
  String? token;
  int? ua;
  UserUpType? upType;
  int? userId;
  double? vipGoldVideoDis;
  int? vipType;
  int? watched;
  int? workNum;
  bool? isInterest;
  int? dynNum; //帖子数
  int? longVideoNum; //长视频数
  int? shortVideoNum; //短视频数
  int? infoNum; //资讯数
  int? playlistNum; //播单数
  int? age; //age
  int? archiveNum;

  UserInfo({
    this.account,
    this.adultGameFreeNum,
    this.aiNum,
    this.area,
    this.attentionHe,
    this.bgImg,
    this.bgImgReview,
    this.bgImgStatus,
    this.bindAccount,
    this.blogger,
    this.bu,
    this.bust,
    this.cityName,
    this.expiredAIVip,
    this.expiredGold,
    this.expiredVip,
    this.favoritesNum,
    this.forbiddenWord,
    this.freeVip,
    this.freeWatches,
    this.gameVip,
    this.gender,
    this.goldWatchNum,
    this.imgDomain,
    this.inviteCode,
    this.inviteUserNum,
    this.level,
    this.likedNum,
    this.loginStatus,
    this.logo,
    this.mobile,
    this.nickName,
    this.label,
    this.noticeNotReadNum,
    this.personSign,
    this.playNum,
    this.proxyCode,
    this.proxyGrade,
    this.recharge,
    this.token,
    this.ua,
    this.upType,
    this.userId,
    this.vipGoldVideoDis,
    this.vipType,
    this.watched,
    this.workNum,
    this.isInterest,
    this.dynNum,
    this.longVideoNum,
    this.shortVideoNum,
    this.infoNum,
    this.playlistNum,
    this.age,
    this.archiveNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('account', account)
      ..put('adultGameFreeNum', adultGameFreeNum)
      ..put('aiNum', aiNum)
      ..put('area', area)
      ..put('attentionHe', attentionHe)
      ..put('bgImg', bgImg)
      ..put('bgImgReview', bgImgReview)
      ..put('bgImgStatus', bgImgStatus)
      ..put('bindAccount', bindAccount)
      ..put('blogger', blogger)
      ..put('bu', bu)
      ..put('bust', bust)
      ..put('cityName', cityName)
      ..put('expiredAIVip', expiredAIVip)
      ..put('expiredGold', expiredGold)
      ..put('expiredVip', expiredVip)
      ..put('favoritesNum', favoritesNum)
      ..put('forbiddenWord', forbiddenWord)
      ..put('freeVip', freeVip)
      ..put('freeWatches', freeWatches)
      ..put('gameVip', gameVip)
      ..put('gender', gender)
      ..put('goldWatchNum', goldWatchNum)
      ..put('imgDomain', imgDomain)
      ..put('inviteCode', inviteCode)
      ..put('inviteUserNum', inviteUserNum)
      ..put('level', level)
      ..put('likedNum', likedNum)
      ..put('loginStatus', loginStatus)
      ..put('logo', logo)
      ..put('mobile', mobile)
      ..put('nickName', nickName)
      ..put('label', label)
      ..put('noticeNotReadNum', noticeNotReadNum)
      ..put('personSign', personSign)
      ..put('playNum', playNum)
      ..put('proxyCode', proxyCode)
      ..put('proxyGrade', proxyGrade)
      ..put('recharge', recharge)
      ..put('token', token)
      ..put('ua', ua)
      ..put('upType', upType)
      ..put('userId', userId)
      ..put('vipGoldVideoDis', vipGoldVideoDis)
      ..put('vipType', vipType)
      ..put('watched', watched)
      ..put('workNum', workNum)
      ..put('isInterest', workNum)
      ..put('dynNum', dynNum)
      ..put('longVideoNum', longVideoNum)
      ..put('shortVideoNum', shortVideoNum)
      ..put('infoNum', infoNum)
      ..put('age', age)
      ..put('playlistNum', playlistNum)
      ..put('archiveNum', archiveNum);
  }

  UserInfo.fromJson(Map<String, dynamic> json) {
    account = json.asString('account');
    adultGameFreeNum = json.asInt('adultGameFreeNum');
    aiNum = json.asInt('aiNum');
    area = json.asString('area');
    attentionHe = json.asBool('attentionHe');
    bgImg = json.asString('bgImg');
    bgImgReview = json.asString('bgImgReview');
    bgImgStatus = json.asInt('bgImgStatus');
    bindAccount = json.asBool('bindAccount');
    blogger = json.asBool('blogger');
    bu = json.asInt('bu');
    bust = json.asString('bust');
    cityName = json.asString('cityName');
    expiredAIVip = json.asString('expiredAIVip');
    expiredGold = json.asString('expiredGold');
    expiredVip = json.asString('expiredVip');
    favoritesNum = json.asInt('favoritesNum');
    forbiddenWord = json.asBool('forbiddenWord');
    freeVip = json.asString('freeVip');
    freeWatches = json.asInt('freeWatches');
    gameVip = json.asBool('gameVip');
    gender = json.asInt('gender');
    goldWatchNum = json.asInt('goldWatchNum');
    imgDomain = json.asString('imgDomain');
    inviteCode = json.asString('inviteCode');
    inviteUserNum = json.asInt('inviteUserNum');
    level = json.asInt('level');
    likedNum = json.asInt('likedNum');
    loginStatus = json.asInt('loginStatus');
    logo = json.asString('logo');
    mobile = json.asString('mobile');
    nickName = json.asString('nickName');
    label = json.asString('label');
    noticeNotReadNum = json.asInt('noticeNotReadNum');
    personSign = json.asString('personSign');
    playNum = json.asInt('playNum');
    proxyCode = json.asString('proxyCode');
    proxyGrade = json.asInt('proxyGrade');
    recharge = json.asBool('recharge');
    token = json.asString('token');
    ua = json.asInt('ua');
    upType = json.asInt('upType');
    userId = json.asInt('userId');
    vipGoldVideoDis = json.asDouble('vipGoldVideoDis');
    vipType = json.asInt('vipType');
    watched = json.asInt('watched');
    workNum = json.asInt('workNum');
    isInterest = json.asBool('isInterest');
    dynNum = json.asInt('dynNum');
    longVideoNum = json.asInt('longVideoNum');
    shortVideoNum = json.asInt('shortVideoNum');
    infoNum = json.asInt('infoNum');
    playlistNum = json.asInt('playlistNum');
    age = json.asInt('age');
    archiveNum = json.asInt('archiveNum');
  }

  static UserInfo toBean(Map<String, dynamic> json) => UserInfo.fromJson(json);
}
