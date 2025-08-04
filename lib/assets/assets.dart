/*
 * @Author: wangdazhuang
 * @Date: 2024-10-21 14:39:39
 * @LastEditTime: 2025-03-15 14:30:29
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/assets/assets.dart
 */
import 'package:mitao_app/generate/app_image_path.dart';

abstract class Assets {
  static const iconFilter = 'assets/home/icon_filter.png';
  static const iconAli = 'assets/images/icons/ali.png';
  static const iconCameraUpload = 'assets/images/icons/camera_upload.png';
  static const iconCart = 'assets/images/icons/cart.png';
  static const iconCheck = 'assets/images/icons/check.png';
  static const iconChecked = 'assets/images/icons/check_y.png';
  static const iconCloseCircleBg = 'assets/images/icons/close_circle_bg.png';
  static const iconClose = 'assets/images/icons/close.png';
  static const iconDownload = 'assets/images/icons/download.png';
  static const iconFavY = 'assets/images/icons/fav_y.png';
  static const iconFav = 'assets/images/icons/fav.png';
  static const iconFloatingBackToTop =
      'assets/images/icons/floating_back_to_top.png';
  static const iconGold = 'assets/images/icons/gold.png';
  static const iconHuan = 'assets/images/icons/huan.png';
  static const iconLikeY = 'assets/images/icons/like_y.png';
  static const iconLike = 'assets/images/icons/like.png';
  static const iconNotice = 'assets/images/icons/notice.png';
  static const iconPayBalance = 'assets/images/icons/pay_balance.png';
  static const iconPlayCircle = 'assets/images/icons/play_circle.png';
  static const iconPlayWhite = 'assets/images/icons/play_white.png';
  static const iconRefresh = 'assets/images/icons/refresh.png';
  static const iconRefreshGradient = 'assets/images/icons/refresh_gradient.png';
  static const iconRightArrow = 'assets/images/icons/right_arrow.png';
  static const iconSearch = 'assets/images/icons/search.png';
  static const iconUploadImg = 'assets/images/icons/upload_img.png';
  static const iconVideoBoxEntry = 'assets/images/icons/video_box_entry.png';
  static const iconWx = 'assets/images/icons/wx.png';
  static const iconYsf = 'assets/images/icons/ysf.png';
  static const icGradient = 'assets/images/icons/ic_gradient.png';
  static const icPlayBufferLoading = 'assets/player/loading.gif';
  static const iconPlusWhite = 'assets/images/icons/ic_plus_white.png';

  /// home
  static const homeVipDiamond = 'assets/home/vip_diamond.png';
  static const homeRankDetailBg = 'assets/home/rank_detail_bg.png';
  static const homeRank = 'assets/home/rank.png';
  static const homeRank1 = 'assets/home/rank1.png';
  static const homeRank2 = 'assets/home/rank2.png';
  static const homeRank3 = 'assets/home/rank3.png';
  static const homeCaiNiXiHuan = 'assets/home/cai_ni_xi_huan.png';
  static const homeLayoutBig = 'assets/home/layout_big.png';
  static const homeLayoutSmall = 'assets/home/layout_small.png';
  static const homeTabBarDrawer = 'assets/home/tab_bar_drawer.png';
  static const homeDouYinEntry = 'assets/home/dou_yin_entry.png';

  /// anime
  static const animePreCalender = 'assets/anime/pre_calender.png';
  static const animeNextMonth = 'assets/anime/next_month.png';
  static const animeLastMonth = 'assets/anime/last_month.png';
  static const animeYgyx = 'assets/anime/yu_gao_ying_xiang.png';
  static const animeCommentLike = 'assets/anime/comment_like.png';
  static const animeCommentLikeY = 'assets/anime/comment_like_y.png';
  static const animeCommentExpand = 'assets/anime/comment_expand.png';

  /// ai
  static const _ai = 'assets/ai';
  // ai/tab
  static const _aiTab = '$_ai/tab';
  static const aiTabClothY = '$_aiTab/cloth_y.png';
  static const aiTabCloth = '$_aiTab/cloth.png';
  static const aiTabFaceImageY = '$_aiTab/face_image_y.png';
  static const aiTabFaceImage = '$_aiTab/face_image.png';
  static const aiTabFaceVideoY = '$_aiTab/face_video_y.png';
  static const aiTabFaceVideo = '$_aiTab/face_video.png';
  static const aiTabFaceCustomY = '$_aiTab/face_custom_y.png';
  static const aiTabFaceCustom = '$_aiTab/face_custom.png';
  // ai/cloth
  static const _aiCloth = '$_ai/cloth';
  static const aiClothCase1 = '$_aiCloth/case_1.png';
  static const aiClothCase2 = '$_aiCloth/case_2.png';
  // ai/face
  static const _aiFace = '$_ai/face';
  static const aiFaceCustom = '$_aiFace/custom.png';
  static const aiFaceExample = '$_aiFace/example.png';
  static const aiFaceImageBanner = '$_aiFace/image_banner.png';
  // ai/home
  static const _aiHome = '$_ai/home';
  static const aiHomeVertialWxts = '$_aiHome/vertical_wxts.png';
  static const aiHomeCase1 = '$_aiHome/case_1.png';
  static const aiHomeCase2 = '$_aiHome/case_2.png';
  static const aiHomeCase3 = '$_aiHome/case_3.png';
  // ai/record
  static const _aiRecord = '$_ai/record';
  static const aiRecordRemove = '$_aiRecord/remove.png';

  //vip
  static const loliIsland = 'assets/mine/img_vip_reource_loliisland.png';
  static const shallowNetwork =
      'assets/mine/img_vip_resource_shallow_network.png';
  static const supremeCard = 'assets/mine/img_vip_resource_supreme.png';
  static const allroundMemberCard =
      'assets/mine/img_vip_resource_allroundmember.png';

  /// system
  static const placeholer = AppImagePath.icon_placeholder;
  static const placeholerV = AppImagePath.icon_placeholder_v;
  static const avatarplaceholer = AppImagePath.icon_avatar;

  // downloag
  static const download_progress = AppImagePath.short_download_progress;
  static const download_wait = AppImagePath.short_download_wait;
  static const download_pause = AppImagePath.short_download_pause;
  static const download_completed = AppImagePath.short_download_completed;

  // edite_user
  static const gender_select = AppImagePath.icon_gender_select;
  static const gender_unselect = AppImagePath.icon_gender_unselect;
  static const grey_arrow = AppImagePath.icon_grey_arrow;
  static const red_arrow = AppImagePath.icon_red_arrow;
}
