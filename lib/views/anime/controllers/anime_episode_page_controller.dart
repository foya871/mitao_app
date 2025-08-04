/*
 * @Author: wangdazhuang
 * @Date: 2024-10-14 16:07:58
 * @LastEditTime: 2024-10-16 09:24:59
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/anime/controllers/anime_episode_page_controller.dart
 */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mitao_app/model/comment/comment_model.dart';
import 'package:mitao_app/model/video_base_model.dart';
import 'package:scrollview_observer/scrollview_observer.dart';

import '../../../http/api/api.dart';
import '../../../model/episode/episode_models.dart';
import '../../../utils/extension.dart';

class AnimeEpisodePageController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  static const tabs = ['评论', '相关影片'];
  static const commentTabIndex = 0;
  static const relateVideoIndex = 1;

  final scrollController = ScrollController();
  late final SliverObserverController observeController;
  final GlobalKey episodeDetailSliverListKey = GlobalKey();
  BuildContext? get detailSliverListCtx =>
      episodeDetailSliverListKey.currentContext;
  String? initJumpEpisodeVideoId;
  EpisodeModel episode = EpisodeModel.empty();
  String? _currentRecrodTime;
  late final TabController tabController;
  final tabIndex = 0.obs;
  final comments = <CommentModel>[].obs;
  final relateVidoes = <VideoBaseModel>[].obs;

  void onTapMonthChange(bool before) {
    if (before) {
      _currentRecrodTime = episode.beforeRecordTime;
    } else {
      _currentRecrodTime = episode.afterRecordTime;
    }
    fetchEpisode();
  }

  void onJumpDetail(int index) {
    observeController.jumpTo(
      index: index,
      sliverContext: detailSliverListCtx,
      offset: (_) => 200,
    );
  }

  void _jumpToDetailByEpisodeVideoId(String? episodeVideoId) {
    if (episodeVideoId == null) return;
    final index = episode.preVideo.indexWhere((e) => e.id == episodeVideoId);
    if (index < 0) return;
    onJumpDetail(index);
  }

  Future<void> fetchEpisode() async {
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchEpisode(_currentRecrodTime);
    if (resp != null) {
      episode = resp;
      change(null, status: RxStatus.success());
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _jumpToDetailByEpisodeVideoId(initJumpEpisodeVideoId);
      });
    } else {
      change(null, status: RxStatus.error());
    }
  }

  Future<void> fetchRelateVideos() async {
    final videos = await Api.fetchEpisodeRelateVideo(1);
    if (videos != null) {
      relateVidoes.clear();
      relateVidoes.addAll(videos);
    }
  }

  @override
  void onInit() {
    initJumpEpisodeVideoId = Get.parameters['episodeVideoId'];
    observeController = SliverObserverController(controller: scrollController);
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addFastListener((index) {
      if (index != tabIndex.value) {
        tabIndex.value = index;
      }
    });
    tabIndex.value = tabController.index;
    fetchEpisode();
    fetchRelateVideos();
    super.onInit();
  }
}
