/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-01-07 17:36:29
 * @FilePath: /mitao_app/lib/src/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:get/get.dart';
import 'package:mitao_app/model/station_model.dart';
import 'package:mitao_app/utils/enum.dart';

import '../model/video_base_model.dart';
import '../views/player/controllers/video_play_controller.dart';

abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const _mainPrefix = '/home';
  static const main = '$_mainPrefix/:tab';

  // home_tab
  static const stationDetailSorting = '/station/detail/sorting';
  static const stationDetailRanking = '/station/detail/ranking';
  static const contentWh = '/content/wh';
  static const contentAv = '/content/av';
  static const contentDetail = '/content/detail';
  static const contentToday = '/content/today';

  // anime_tab
  static const episode = '/episode';

  static const launch = '/launch';
  static const videoplay = '/videoplay';
  static const portrayPlay = '/portray/play';
  static const search = '/search';
  static const searchresult = '/searchresult';
  static const filmLibrary = '/film_library';
  static const videotag = '/videotag';
  static const tagvideos = '/tagvideos';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const vip = '/vip';
  static const recharge = '/recharge';
  static const vipRecord = '/vipRecord';
  static const rechargeRecord = '/rechargeRecord';
  static const share = '/share'; //我的分享
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const loginregist = '/loginregist';

  static const minebuy = '/mine/minebuy';
  static const download = '/download';
  static const addlitevideos = '/addlitevideos';
  static const choosetags = "/choosetags";
  static const addliteVideoRule = "/addliteVideoRule";

  ///mine
  static const accountcredentials = '/mine/accountcredentials';
  static const profitmain = "/profitmain";
  static const editusername = '/mine/editusername';
  static const edituserintroduction = '/mine/edituserintroduction';
  static const settingaccountpwd = '/mine/settingaccountpwd';
  static const edituserinfo = '/mine/edituserinfo';
  static const imageviewer = '/imageviewer';
  static const rechargehint = '/rechargehint';
  static const retrieveaccount = '/mine/retrieveaccount';
  static const scannercode = '/mine/scannercode';
  static const exchangevippage = '/mine/exchangevippage';
  static const invitecodepage = '/mine/invitecodepage';
  static const settingpage = '/mine/settingpage';
  static const my_publications = '/mine/my_publications';
  static const my_publications_local_drafts =
      '/mine/my_publications/local_drafts';
  static const favorite = '/mine/favorite';
  static const group = '/mine/group';
  static const watch = '/mine/watch';
  static const buy = '/mine/buy';
  static const attention = '/mine/attention';
  static const service = '/mine/service';
  static const setpassword = '/mine/setpassword';
  static const openpasswordpage = '/mine/openpasswordpage';
  static const changedesktoppage = '/mine/changedesktoppage';
  static const groupbuymemberspage = '/mine/groupbuymemberspage';
  static const groupbuymemberssuccesspage = '/mine/groupbuymemberssuccesspage';

  static const mine_fans_followers = '/mine/fans_followers';
  static const mine_new_followers = '/mine/new_followers';
  static const mine_messagepage_content = '/mine/message_center';
  static const mine_interaction_messages =
      '/mine/message_center/interaction_messages';
  static const mine_system_notifications =
      '/mine/message_center/system_notifications';
  static const mine_liked = "/mine/liked";

  ///community
  static const topic = '/community/topic';
  static const topicDetail = '/community/topicDetail';
  static const bloggerDetail = '/community/bloggerDetail';
  static const postCommunity = '/community/post';
  static const communityDetail = '/community/communityDetail';
  static const infoPromotionDetail = '/community/infoPromotionDetail';

  ///engagement
  static const engagementDetail = '/engagement/engagementDetail';
  static const engagementStationMorePage =
      '/engagement/engagementStationMorePage';
  static const engagement_search = '/engagement/search';
  static const engagement_search_result = '/engagement/search/result';

  ///unbox
  static const unboxPage = '/unbox/unboxPage';

  static const shortvideoplayer = '/shortvideoplayer';

  static const welfare = '/welfare';

  static const adultGameStrategy = '/adult/game/strategy';

  static const adultGameListByCollection = '/adult/game/list/by/collection';

  static const adultGameDetail = '/adult/game/detail';

  static const adultGameSearchResult = '/adult/game/search/result';

  static const audltGameSearchHot = '/audlt/game/search/hot';

  //comics
  static const bookshelf = '/bookshelf';

  ///novel(小说)
  static const novel = '/novel';
  static const novel_search = '/novel/search';
  static const novel_search_result = '/novel/search/result';
  static const novel_tag = '/novel/tag';
  static const novel_details = '/novel/details';

  // 抖音
  static const douYin = '/douyin';

  // 播单详情
  static const playlistDetail = '/playlistDetail';

  static const blogger = '/bloger';

  /// product
// static const productDetail = '/product/detail';

  /// resource
// static const resourceDetail = '/resource/detail';
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome([MainTabName tab = MainTabNameEnum.home]) =>
      offNamed('${Routes._mainPrefix}/$tab');

  toPlayVideo({required int videoId}) {
    if (Get.isRegistered<VideoPlayController>()) {
      final vc = Get.find<VideoPlayController>();
      vc.fetchVideoDetailByVideoId(videoId);
      until(
          (route) => (route.settings.name ?? '').startsWith(Routes.videoplay));
      return;
    }
    toNamed(
      Routes.videoplay,
      parameters: {
        'id': videoId.toString(),
      },
    );
  }

  toPortrayPlay({required int portrayPicId}) => toNamed(
        Routes.portrayPlay,
        parameters: {
          'portrayPicId': portrayPicId.toString(),
        },
      );

  toComonVideoPlay({required String url, double? asp}) =>
      toNamed(Routes.commonplayer,
          arguments: url,
          parameters: asp != null ? {'asp': asp.toString()} : null);

  toStationDetail(StationModel station) {
    if (station.detailStyle == StationDetailStyle.h1Rank) {
      toNamed(
        Routes.stationDetailRanking,
        arguments: {'station': station},
      );
    } else {
      toNamed(
        Routes.stationDetailSorting,
        arguments: {'station': station},
      );
    }
  }

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toShortVideoPlay(List<VideoBaseModel> items, {int? initVideoId}) => toNamed(
        Routes.shortvideoplayer,
        arguments: {'videos': items, 'initVideoId': initVideoId},
      );

// toProductDetail({required int id}) => toNamed(
//       Routes.productDetail,
//       parameters: {'id': id.toString()},
//     );

// toResourceDetail({required int id}) => toNamed(
//       Routes.resourceDetail,
//       parameters: {'id': id.toString()},
//     );

  toContentDetail(int contentId) =>
      toNamed(Routes.contentDetail, parameters: {'id': '$contentId'});

  toTopicDetail({required String name}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'name': name,
        },
      );

  toBloggerDetail({required int userId}) => toNamed(
        Routes.bloggerDetail,
        parameters: {
          'userId': '$userId',
        },
      );

  toCommunityDetail({required int dynamicId}) => toNamed(
        Routes.communityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toInfoPromotionDetail({required int infoId}) => toNamed(
        Routes.infoPromotionDetail,
        parameters: {
          'infoId': '$infoId',
        },
      );

  toEngagementDetail({required int meetUserId}) => toNamed(
        Routes.engagementDetail,
        parameters: {
          'meetUserId': '$meetUserId',
        },
      );

  toEngagementStationMore(
          {required int stationId, required String stationName}) =>
      toNamed(
        Routes.engagementStationMorePage,
        parameters: {
          'stationId': '$stationId',
          'stationName': stationName,
        },
      );

  toEpisode([String? episodeVideoId]) => toNamed(
        Routes.episode,
        parameters:
            episodeVideoId != null ? {'episodeVideoId': episodeVideoId} : null,
      );

  toPostCommunity({required int type}) =>
      toNamed(Routes.postCommunity, parameters: {
        'type': '$type',
      });

  toGameDetail(int id) => toNamed(
        Routes.adultGameDetail,
        parameters: {
          "id": id.toString(),
        },
      );

  toAdultGameSearchResultByWord(String word) => toNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toAdultGameSearchResultByWordReplace(String word) => offNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toPlaylistDetail(int playlistId) =>
      toNamed(Routes.playlistDetail, arguments: {'playlistId': playlistId});
}
