/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-01-18 13:55:45
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/routes/pages.dart
 */
import 'package:get/get.dart';
import 'package:mitao_app/components/image_viewer/image_viewer_bindings.dart';
import 'package:mitao_app/components/image_viewer/image_viewer_page.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/adult_game/detail/binding.dart';
import 'package:mitao_app/views/adult_game/detail/view.dart';
import 'package:mitao_app/views/adult_game/list_by_collection/binding.dart';
import 'package:mitao_app/views/adult_game/list_by_collection/view.dart';
import 'package:mitao_app/views/adult_game/sarch_result/binding.dart';
import 'package:mitao_app/views/adult_game/sarch_result/view.dart';
import 'package:mitao_app/views/adult_game/search_hot/view.dart';
import 'package:mitao_app/views/adult_game/strategy/view.dart';
import 'package:mitao_app/views/anime/bindings/anime_episode_page_bindings.dart';
import 'package:mitao_app/views/anime/views/anime_episode_page.dart';
import 'package:mitao_app/views/comics/comics_bookshelf.dart';
import 'package:mitao_app/views/community/bindins/blogger_detail_page_bindings.dart';
import 'package:mitao_app/views/community/bindins/community_detail_page_bindings.dart';
import 'package:mitao_app/views/community/bindins/info_promotion_detail_page_bindings.dart';
import 'package:mitao_app/views/community/bindins/topic_detail_page_bindings.dart';
import 'package:mitao_app/views/community/bindins/topic_page_bindings.dart';
import 'package:mitao_app/views/community/controllers/add_lite_video_controller.dart';
import 'package:mitao_app/views/community/views/add_lite_videos.dart';
import 'package:mitao_app/views/community/views/blogger_detail_page.dart';
import 'package:mitao_app/views/community/views/community_detail_page.dart';
import 'package:mitao_app/views/community/views/info_promotion_detail_page.dart';
import 'package:mitao_app/views/community/views/select_tags.dart';
import 'package:mitao_app/views/community/views/topic_detail_page.dart';
import 'package:mitao_app/views/community/views/topic_list_page.dart';
import 'package:mitao_app/views/douyin/bindings/dou_yin_page_bindings.dart';
import 'package:mitao_app/views/douyin/views/dou_yin_page.dart';
import 'package:mitao_app/views/engagement/bindins/engagement_detail_page_bindings.dart';
import 'package:mitao_app/views/engagement/bindins/engagement_station_more_page_bindings.dart';
import 'package:mitao_app/views/engagement/controllers/engagement_search_page_controller.dart';
import 'package:mitao_app/views/engagement/controllers/engagement_search_result_page_controller.dart';
import 'package:mitao_app/views/engagement/views/engagement_detail_page.dart';
import 'package:mitao_app/views/engagement/views/engagement_search_page.dart';
import 'package:mitao_app/views/engagement/views/engagement_search_result_page.dart';
import 'package:mitao_app/views/engagement/views/engagement_station_more_page.dart';
import 'package:mitao_app/views/home/bindings/content/content_actress_detail_page_bindings.dart';
import 'package:mitao_app/views/home/bindings/content/content_actress_today_page_bindings.dart';
import 'package:mitao_app/views/home/bindings/content/content_av_page_bindings.dart';
import 'package:mitao_app/views/home/bindings/content/content_wh_bindings.dart';
import 'package:mitao_app/views/home/bindings/station/station_detail_with_ranking_page_bindings.dart';
import 'package:mitao_app/views/home/bindings/station/station_detail_with_sorting_page_bindings.dart';
import 'package:mitao_app/views/home/followed/blogger/blogger_controller.dart';
import 'package:mitao_app/views/home/followed/blogger/blogger_page.dart';
import 'package:mitao_app/views/home/followed/followed_controller.dart';
import 'package:mitao_app/views/home/followed/followed_page.dart';
import 'package:mitao_app/views/home/views/content/content_actress_detail_page.dart';
import 'package:mitao_app/views/home/views/content/content_actress_today_page.dart';
import 'package:mitao_app/views/home/views/content/content_av_page.dart';
import 'package:mitao_app/views/home/views/content/content_wh_page.dart';
import 'package:mitao_app/views/home/views/station/station_detail_with_ranking_page.dart';
import 'package:mitao_app/views/home/views/station/station_detail_with_sorting_page.dart';
import 'package:mitao_app/views/launch_page.dart';
import 'package:mitao_app/views/main/bindings/main_bindings.dart';
import 'package:mitao_app/views/main/views/main_page.dart';
import 'package:mitao_app/views/mine/attention/bindings/attention_page_binding.dart';
import 'package:mitao_app/views/mine/attention/views/attention_page.dart';
import 'package:mitao_app/views/mine/buy/bindings/buy_video_page_binding.dart';
import 'package:mitao_app/views/mine/buy/views/buy_video_page.dart';
import 'package:mitao_app/views/mine/fans_followers/controllers/fans_followers_page_controller.dart';
import 'package:mitao_app/views/mine/fans_followers/views/fans_followers_page.dart';
import 'package:mitao_app/views/mine/favorite/views/favorite_page.dart';
import 'package:mitao_app/views/mine/frontpage/account_credentials_page.dart';
import 'package:mitao_app/views/mine/frontpage/bindings/announcement/announcement_list_page_bindings.dart';
import 'package:mitao_app/views/mine/frontpage/bindings/edituserinfo/edituserinfo_page_bindings.dart';
import 'package:mitao_app/views/mine/frontpage/bindings/loginregister/login_register_page_bindings.dart';
import 'package:mitao_app/views/mine/frontpage/bindings/setpage/setpwd_page_bindings.dart';
import 'package:mitao_app/views/mine/frontpage/bindings/sharecodepage/share_code_page_bindings.dart';
import 'package:mitao_app/views/mine/frontpage/edituser_name_page.dart';
import 'package:mitao_app/views/mine/frontpage/edituserintroduction_page.dart';
import 'package:mitao_app/views/mine/frontpage/exchange_vip_page.dart';
import 'package:mitao_app/views/mine/frontpage/group_buying_members_page.dart';
import 'package:mitao_app/views/mine/frontpage/invite_code_page.dart';
import 'package:mitao_app/views/mine/frontpage/login_register_page.dart';
import 'package:mitao_app/views/mine/frontpage/mine_buy_page.dart';
import 'package:mitao_app/views/mine/frontpage/mine_retrieve_account.dart';
import 'package:mitao_app/views/mine/frontpage/official_announcement_page.dart';
import 'package:mitao_app/views/mine/frontpage/qr_code_scanner.dart';
import 'package:mitao_app/views/mine/frontpage/set_password_page.dart';
import 'package:mitao_app/views/mine/frontpage/setting_account_pwd_page.dart';
import 'package:mitao_app/views/mine/frontpage/setting_page.dart';
import 'package:mitao_app/views/mine/joined_topic/joined_group_page.dart';
import 'package:mitao_app/views/mine/liked/liked_controller.dart';
import 'package:mitao_app/views/mine/liked/liked_page.dart';
import 'package:mitao_app/views/mine/message_center/controllers/interaction_messages_page_controller.dart';
import 'package:mitao_app/views/mine/message_center/controllers/mine_message_center_page_controller.dart';
import 'package:mitao_app/views/mine/message_center/controllers/system_notifications_page_controller.dart';
import 'package:mitao_app/views/mine/message_center/views/interaction_messages_page.dart';
import 'package:mitao_app/views/mine/message_center/views/mine_message_center_page.dart';
import 'package:mitao_app/views/mine/message_center/views/system_notifications_page.dart';
import 'package:mitao_app/views/mine/my_publications/controllers/dy_page_controller.dart';
import 'package:mitao_app/views/mine/my_publications/controllers/posts_page_controller.dart';
import 'package:mitao_app/views/mine/my_publications/view/my_publications_page.dart';
import 'package:mitao_app/views/mine/my_publications/view/posts_local_drafts_page.dart';
import 'package:mitao_app/views/mine/new_follower/controllers/new_followers_page_controller.dart';
import 'package:mitao_app/views/mine/new_follower/views/new_followers_page.dart';
import 'package:mitao_app/views/mine/profit/profit_main.dart';
import 'package:mitao_app/views/mine/profit/spread_list_controller.dart';
import 'package:mitao_app/views/mine/recharge/bindings/recharge_page_binding.dart';
import 'package:mitao_app/views/mine/recharge/views/recharge_hint_page.dart';
import 'package:mitao_app/views/mine/recharge/views/recharge_page.dart';
import 'package:mitao_app/views/mine/record/bindings/recharge_record_binding.dart';
import 'package:mitao_app/views/mine/record/bindings/share_record_binding.dart';
import 'package:mitao_app/views/mine/record/bindings/vip_record_binding.dart';
import 'package:mitao_app/views/mine/record/views/recharge_record_page.dart';
import 'package:mitao_app/views/mine/record/views/share_record_page.dart';
import 'package:mitao_app/views/mine/record/views/vip_record_page.dart';
import 'package:mitao_app/views/mine/share/views/share_page.dart';
import 'package:mitao_app/views/mine/vip/bindings/vip_page_binding.dart';
import 'package:mitao_app/views/mine/vip/views/vip_page.dart';
import 'package:mitao_app/views/mine/watch/bindings/watch_video_page_binding.dart';
import 'package:mitao_app/views/mine/watch/views/watch_video_page.dart';
import 'package:mitao_app/views/no_signal/no_net_work_page.dart';
import 'package:mitao_app/views/no_signal/no_signal.dart';
import 'package:mitao_app/views/novel/controllers/novel_details_page_controller.dart';
import 'package:mitao_app/views/novel/controllers/novel_page_controller.dart';
import 'package:mitao_app/views/novel/controllers/novel_search_page_controller.dart';
import 'package:mitao_app/views/novel/controllers/novel_search_page_result_controller.dart';
import 'package:mitao_app/views/novel/views/novel_details_page.dart';
import 'package:mitao_app/views/novel/views/novel_page.dart';
import 'package:mitao_app/views/novel/views/novel_search_page.dart';
import 'package:mitao_app/views/novel/views/novel_search_result_page.dart';
import 'package:mitao_app/views/player/common_player_page.dart';
import 'package:mitao_app/views/player/video_play_page.dart';
import 'package:mitao_app/views/playlist/bindings/playlist_detail_page_bindings.dart';
import 'package:mitao_app/views/playlist/views/playlist_detail_page.dart';
import 'package:mitao_app/views/portray_play/binding.dart';
import 'package:mitao_app/views/portray_play/view.dart';
import 'package:mitao_app/views/search/film_library/film_library_page.dart';

// import 'package:mitao_app/src/views/products/product_detil_page.dart';
// import 'package:mitao_app/src/views/resource/resource_detail_page.dart';

import 'package:mitao_app/views/search/result/search_result_bindings.dart';
import 'package:mitao_app/views/search/result/search_result_page.dart';
import 'package:mitao_app/views/search/search_page.dart';
import 'package:mitao_app/views/search/search_page_bindings.dart';
import 'package:mitao_app/views/short_video_player/short_video_player_page.dart';
import 'package:mitao_app/views/short_video_player/short_video_player_page_bindings.dart';
import 'package:mitao_app/views/unbox/unbox_info_page.dart';
import 'package:mitao_app/views/unbox/unbox_info_page_controller.dart';
import 'package:mitao_app/views/welfare/binding.dart';
import 'package:mitao_app/views/welfare/view.dart';

import '../views/community/views/add_video_rule.dart';
import '../views/mine/download/download_page.dart';
import '../views/mine/edite_user_info/edite_user_info_view.dart';
import '../views/mine/frontpage/bindings/groupbuymember/groupbuymember_page_bindings.dart';
import '../views/mine/frontpage/bindings/groupbuymember/groupbuymembersuccess_page_bindings.dart';
import '../views/mine/frontpage/bindings/setpage/mineset_page_bindings.dart';
import '../views/mine/frontpage/group_buying_members_success_page.dart';
import '../views/mine/frontpage/set_privacy_icon_page.dart';
import '../views/mine/joined_topic/joined_group_page_controller.dart';
import '../views/mine/profit/dynamic/profit_dynamic_list_controller.dart';
import '../views/player/controllers/common_video_play_controller.dart';
import '../views/player/controllers/video_play_controller.dart';

class Pages {
  Pages._();

  static final pages = [
    GetPage(name: Routes.no_net_work, page: () => const NoNetWorkPage()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),
    GetPage(
      name: Routes.videoplay,
      page: () => const VideoPlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoPlayController>(() => VideoPlayController());
      }),
    ),
    GetPage(
      name: Routes.search,
      page: () => const SearchPage(),
      binding: SearchPageBindings(),
    ),
    GetPage(
      name: Routes.searchresult,
      page: () => const SearchResultPage(),
      binding: SearchResultBindings(),
    ),

    GetPage(
      name: Routes.novel,
      page: () => const NovelPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NovelPageController>(() => NovelPageController());
      }),
    ),
    GetPage(
      name: Routes.filmLibrary,
      page: () => FilmLibraryPage(),
    ),
    GetPage(
      name: Routes.novel_search,
      page: () => const NovelSearchPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NovelSearchPageController>(
            () => NovelSearchPageController());
      }),
    ),
    GetPage(
      name: Routes.novel_search_result,
      page: () => const NovelSearchResultPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NovelSearchResultPageController>(
            () => NovelSearchResultPageController());
      }),
    ),
    GetPage(
      name: Routes.novel_details,
      page: () => const NovelDetailsPage(),
      binding: BindingsBuilder(() {
        Get.create<NovelDetailsPageController>(
            () => NovelDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.douYin,
      page: () => const DouYinPage(),
      binding: DouYinPageBindings(),
    ),
    GetPage(
      name: Routes.playlistDetail,
      page: () => const PlaylistDetailPage(),
      binding: PlaylistDetailPageBindings(),
    ),
    GetPage(
      name: Routes.vip,
      page: () => VipPage(),
      binding: VipPageBinding(),
    ),
    GetPage(
      name: Routes.recharge,
      page: () => const RechargePage(),
      binding: RechargePageBinding(),
    ),
    GetPage(
      name: Routes.download,
      page: () => DownloadPage(),
    ),

    GetPage(
      name: Routes.profitmain,
      page: () => const ProfitMain(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SpreadListController>(() => SpreadListController());
        Get.lazyPut<ProfitDynamicListController>(
            () => ProfitDynamicListController());
      }),
    ),
    GetPage(
      name: Routes.annews,
      page: () => const OfficialAnnouncementPage(),
      binding: AnnouncementListPageBindings(),
    ),
    GetPage(
      name: Routes.vipRecord,
      page: () => const VipRecordPage(),
      binding: VipRecordBinding(),
    ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.rechargeRecord,
      page: () => const RechargeRecordPage(),
      binding: RechargeRecordBinding(),
    ),
    GetPage(
      name: Routes.share,
      page: () => const SharePage(),
      // binding: SharePageBinding(),
    ),
    GetPage(
      name: Routes.shareRecord,
      page: () => const ShareRecordPage(),
      binding: ShareRecordBinding(),
    ),
    GetPage(
      name: Routes.stationDetailSorting,
      page: () => const StationDetailWithSortingPage(),
      binding: StationDetailWithSortingPageBindings(),
    ),
    GetPage(
      name: Routes.stationDetailRanking,
      page: () => const StationDetailWithRankingPage(),
      binding: StationDetailWithRankingPageBindings(),
    ),
    GetPage(
      name: Routes.my_publications,
      page: () => const MyPublicationsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<PostsPageController>(() => PostsPageController());
        Get.lazyPut<DyPageController>(() => DyPageController());
      }),
    ),

    /// 发布小视频
    GetPage(
      name: Routes.addlitevideos,
      page: () => AddLiteVideos(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AddLiteVideoController>(() => AddLiteVideoController());
      }),
    ),

    /// 选择视频标签
    GetPage(
      name: Routes.choosetags,
      page: () => const SelectTags(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AddLiteVideoController>(() => AddLiteVideoController());
      }),
    ),

    /// 发布规则
    GetPage(
      name: Routes.addliteVideoRule,
      page: () => const AddVideoRule(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AddLiteVideoController>(() => AddLiteVideoController());
      }),
    ),

    GetPage(
      name: Routes.my_publications_local_drafts,
      page: () => const PostsLocalDraftsPage(),
      // binding: BindingsBuilder(() {
      //   Get.lazyPut<PostsPageController>(() => PostsPageController());
      // }),
    ),
    GetPage(
      name: Routes.favorite,
      page: () => FavoritePage(),
      // binding: FavoritePageBinding(),
    ),
    GetPage(
      name: Routes.watch,
      page: () => const WatchVideoPage(),
      binding: WatchVideoPageBinding(),
    ),
    GetPage(
      name: Routes.buy,
      page: () => const BuyVideoPage(),
      binding: BuyVideoPageBinding(),
    ),
    GetPage(
      name: Routes.attention,
      page: () => AttentionPage(),
      binding: AttentionPageBinding(),
    ),
    GetPage(
      name: Routes.loginregist,
      page: () => const LoginRegisterPage(),
      binding: LoginRegisterPageBindings(),
    ),
    GetPage(
      name: Routes.mine_fans_followers,
      page: () => const FansFollowersPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FansFollowersPageController>(
            () => FansFollowersPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_new_followers,
      page: () => const NewFollowersPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NewFollowersPageController>(
            () => NewFollowersPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_messagepage_content,
      page: () => const MineMessageCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MineMessageCenterPageController>(
            () => MineMessageCenterPageController());
      }),
    ),

    GetPage(
      name: Routes.group,
      page: () => JoinedGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<JoinedGroupPageController>(
            () => JoinedGroupPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_interaction_messages,
      page: () => const InteractionMessagesPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<InteractionMessagesPageController>(
            () => InteractionMessagesPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_system_notifications,
      page: () => const SystemNotificationsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SystemNotificationsPageController>(
            () => SystemNotificationsPageController());
      }),
    ),
    GetPage(
      name: Routes.accountcredentials,
      page: () => const AccountCredentialsPage(),
    ),
    GetPage(
      name: Routes.editusername,
      page: () => const EdituserNamePage(),
      binding: EditUserInfoPageBindings(),
    ),
    GetPage(
      name: Routes.edituserintroduction,
      page: () => const EditUserIntroductionPage(),
      binding: EditUserInfoPageBindings(),
    ),
    GetPage(
      name: Routes.settingaccountpwd,
      page: () => const SettingAccountPwdPage(),
    ),
    GetPage(
      name: Routes.edituserinfo,
      page: () => EditeUserInfoPage(),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),
    GetPage(
      name: Routes.rechargehint,
      page: () => const RechargeHintPage(),
    ),
    GetPage(
      name: Routes.retrieveaccount,
      page: () => const MineRetrieveAccount(),
    ),
    GetPage(
      name: Routes.scannercode,
      page: () => ScanPage(),
    ),
    GetPage(
      name: Routes.portrayPlay,
      page: () => const PortrayPlayPage(),
      binding: PicturePlayBindings(),
    ),
    GetPage(
      name: Routes.episode,
      page: () => const AnimeEpisodePage(),
      binding: AnimeEpisodePageBindings(),
    ),
    GetPage(
      name: Routes.blogger,
      page: () => const BloggerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BloggerController());
      }),
    ),
    ...shortVideoRelated,
    ...comics,
    ...content,
    ...unbox,
  ];

  static final unbox = <GetPage>[
    GetPage(
      name: Routes.unboxPage,
      page: () => const UnboxInfoPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => UnboxInfoPageController());
      }),
    ),
  ];

  /// ******************短视频相关
  static final shortVideoRelated = <GetPage>[
    GetPage(
      name: Routes.shortvideoplayer,
      page: () => const ShortVideoPlayerPage.local(),
      binding: ShortVideoPlayerPageBindings(),
    ),
    GetPage(
      name: Routes.mine_liked,
      page: () => const LikedPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LikedController());
      }),
    )
  ];

  static final comics = <GetPage>[
    GetPage(
      name: Routes.bookshelf,
      page: () => const ComicsBookshelf(),
    ),
  ];

  static final content = <GetPage>[
    GetPage(
      name: Routes.contentWh,
      page: () => const ContentWhPage(),
      binding: ContentWhPageBindings(),
    ),
    GetPage(
      name: Routes.contentAv,
      page: () => const ContentAvPage(),
      binding: ContentAvPageBindings(),
    ),
    GetPage(
      name: Routes.contentDetail,
      page: () => const ContentActressDetailPage(),
      binding: ContentActressDetailPageBindings(),
    ),
    GetPage(
      name: Routes.contentToday,
      page: () => const ContentActressTodayPage(),
      binding: ContentActressTodayPageBindings(),
    ),
    GetPage(
      name: Routes.topic,
      page: () => const TopicListPage(),
      binding: TopicPageBinding(),
    ),
    GetPage(
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: TopicDetailPageBinding(),
    ),
    GetPage(
      name: Routes.bloggerDetail,
      page: () => const BloggerDetailPage(),
      binding: BloggerDetailPageBindings(),
    ),
    GetPage(
      name: Routes.communityDetail,
      page: () => const CommunityDetailPage(),
      binding: CommunityDetailPageBindings(),
    ),
    GetPage(
      name: Routes.infoPromotionDetail,
      page: () => const InfoPromotionDetailPage(),
      binding: InfoPromotionDetailPageBindings(),
    ),
    GetPage(
      name: Routes.engagementDetail,
      page: () => const EngagementDetailPage(),
      binding: EngagementDetailPageBindings(),
    ),
    GetPage(
      name: Routes.engagementStationMorePage,
      page: () => const EngagementStationMorePage(),
      binding: EngagementStationMorePageBindings(),
    ),
    GetPage(
      name: Routes.engagement_search,
      page: () => const EngagementSearchPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<EngagementSearchPageController>(
            () => EngagementSearchPageController());
      }),
    ),
    GetPage(
      name: Routes.engagement_search_result,
      page: () => const EngagementSearchResultPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<EngagementSearchResultPageController>(
            () => EngagementSearchResultPageController());
      }),
    ),
    GetPage(
      name: Routes.welfare,
      page: () => const WelfarePage(),
      binding: WelfareBindings(),
    ),
    GetPage(
      name: Routes.adultGameStrategy,
      page: () => const AdultGameStrategyPage(),
    ),
    GetPage(
      name: Routes.adultGameListByCollection,
      page: () => const AdultGameListByCollectionPage(),
      binding: AdultGameListByCollectionControllsBindings(),
    ),
    GetPage(
      name: Routes.minebuy,
      page: () => MineBuyPage(),
    ),
    // binding: FavoritePageBinding(),
    GetPage(
      name: Routes.adultGameDetail,
      page: () => const AdultGameDetailPage(),
      binding: AdultGameDetailControllBinding(),
    ),
    GetPage(
      name: Routes.exchangevippage,
      page: () => const ExchangeVipPage(),
      binding: EditUserInfoPageBindings(),
    ),
    GetPage(
      name: Routes.adultGameSearchResult,
      page: () => const AdultGameSearchResultPage(),
      binding: AdultGameSearchResultControllsBindings(),
    ),
    GetPage(
      name: Routes.audltGameSearchHot,
      page: () => const AdultGameSearchHotPage(),
    ),
    GetPage(
      name: Routes.invitecodepage,
      page: () => const InviteCodePage(),
      binding: ShareCodePageBindings(),
    ),
    GetPage(
      name: Routes.settingpage,
      page: () => const SettingPage(),
      binding: MineSetPageBindings(),
    ),
    GetPage(
      name: Routes.setpassword,
      page: () => SetPasswordPage(),
      binding: SetPwdPageBindings(),
    ),
    GetPage(
      name: Routes.changedesktoppage,
      page: () => const SetPrivacyIconPage(),
    ),
    GetPage(
      name: Routes.groupbuymemberspage,
      page: () => const GroupBuyMembersPage(),
      binding: GeoupBuyMemberPageBindings(),
    ),
    GetPage(
      name: Routes.groupbuymemberssuccesspage,
      page: () => const GroupBuyMembersSuccessPage(),
      binding: GeoupBuyMemberSuccessPageBindings(),
    ),
  ];
}
