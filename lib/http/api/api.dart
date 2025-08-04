/*
 * @Author: wdz
 * @Date: 2025-04-30 17:25:46
 * @LastEditTime: 2025-06-19 20:48:31
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /mitao_app/lib/http/api/api.dart
 */
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:mitao_app/model/blogger/blogger_models.dart';
import 'package:mitao_app/model/community/archive_model.dart';
import 'package:mitao_app/model/engagement/engagement_model.dart';
import 'package:mitao_app/model/engagement/engagement_station_model.dart';
import 'package:mitao_app/model/mine/system_notice_model.dart';
import 'package:mitao_app/model/playlist/playlist_models.dart';
import 'package:mitao_app/utils/logger.dart';
import 'package:mitao_app/views/storage_service.dart';

import '../../model/ai/ai_models.dart';
import '../../model/blogger/blogger_video_collection.dart';
import '../../model/classify/classify_models.dart';
import '../../model/comment/comment_model.dart';
import '../../model/community/community_model.dart';
import '../../model/community/community_topic_model.dart';
import '../../model/content_model.dart';
import '../../model/deduct/deduct_models.dart';
import '../../model/episode/episode_models.dart';
import '../../model/mine/profit_dynamic_item_model.dart';
import '../../model/mine/profit_total_model.dart';
import '../../model/mine/publications_posts_model.dart';
import '../../model/mine/record_model.dart';
import '../../model/mine/resource_model.dart';
import '../../model/mine/service_model.dart';
import '../../model/mine/share_link_model.dart';
import '../../model/mine/share_record_model.dart';
import '../../model/mine/spread_user_model.dart';
import '../../model/novel/novel_chapters_details_model.dart';
import '../../model/novel/novel_classify_model.dart';
import '../../model/novel/novel_details_model.dart';
import '../../model/novel/novel_hot_tag_model.dart';
import '../../model/novel/novel_model.dart';
import '../../model/novel/novel_tag_model.dart';
import '../../model/pay/pay_link_model.dart';
import '../../model/pay/play_list_model.dart';
import '../../model/pay/recharge_request_model.dart';
import '../../model/play/cdn_model.dart';
import '../../model/play/time_discount_model.dart';
import '../../model/play/video_detail_model.dart';
import '../../model/search/search_res_model.dart';
import '../../model/station_model.dart';
import '../../model/tag/classify_tags_model.dart';
import '../../model/user/user_info_model.dart';
import '../../model/video_actress_model.dart';
import '../../model/video_base_model.dart';
import '../../utils/consts.dart';
import '../../utils/enum.dart';
import '../service/api_code.dart';
import '../service/base_repsponse_model.dart';
import '../service/api_service.dart';

part 'api_ai.dart';
part 'api_classify.dart';
part 'api_community.dart';
part 'api_content.dart';
part 'api_deduct.dart';
part 'api_engagement.dart';
part 'api_episode.dart';
part 'api_info_promotion.dart';
part 'api_mine.dart';
part 'api_novel.dart';
part 'api_playlist.dart';
part 'api_short_player.dart';
part 'api_station.dart';
part 'api_sys.dart';
part 'api_user.dart';
part 'api_video.dart';
part 'api_blogger.dart';

class _Api {}

// ignore: non_constant_identifier_names
final Api = _Api();
