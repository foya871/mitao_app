import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/playlist/playlist_models.dart';
import 'package:mitao_app/model/video_base_model.dart';
import 'package:mitao_app/utils/busy_future.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/utils.dart';

import '../../player/views/comment_list.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final int? playlistId;
  final int sortType;
  _DataKeeper(
      {required this.tabKey, required this.playlistId, required this.sortType});

  @override
  bool get useObs => _useObs;

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    if (playlistId == null) return null;

    return Api.fetchPlaylistVideos(
      playlistId: playlistId!,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }
}

class PlaylistDetailPageController extends BaseRefreshDefaultTabController
    with BusyFuture {
  static final sortTabs = ['最近更新', '最多观看', '最多收藏'];
  static const sortTabIndexLatest = 0;
  static const sortTabIndexMostPlayed = 1;
  static const sortTabIndexMostFav = 2;

  static int getSortTypeByIndex(int tabIndex) {
    return switch (tabIndex) {
      sortTabIndexLatest => 1,
      sortTabIndexMostPlayed => 2,
      sortTabIndexMostFav => 3,
      _ => 1,
    };
  }

  int? playlistId = 0;
  final info = VideoPlaylistInfoModel.empty().obs;
  final videoLayout = VideoLayout.big.obs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tabKey: key,
      playlistId: playlistId,
      sortType: getSortTypeByIndex(key.index),
    );
  }

  void onTapLike() async {
    if (playlistId == null) return;
    busyCall('like', () async {
      final ok = await Api.tooglePlaylistLike(
        playlistId: playlistId!,
        like: info.value.like,
      );
      if (ok) {
        info.update((v) {
          v?.like = !info.value.like;
        });
      }
    });
  }

  void onTapFav() {
    if (playlistId == null) return;
    busyCall('fav', () async {
      final ok = await Api.tooglePlaylistFavorite(
        playlistId: playlistId!,
        favorite: info.value.favorite,
      );
      if (ok) {
        info.update((v) {
          v?.favorite = !info.value.favorite;
        });
      }
    });
  }

  void onTapComment(int num) {
    if (playlistId == null) return;
    Get.bottomSheet(
      Container(
        width: double.infinity,
        height: 500.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.w),
            topRight: Radius.circular(15.w),
          ),
        ),
        child: PlayCommentList(
          videoId: playlistId,
          type: CommentTypeEnumValue.short,
          commentCount: num,
        ),
      ),
    );
  }

  void onTapLayout() {
    if (videoLayout.value == VideoLayout.small) {
      videoLayout.value = VideoLayout.big;
    } else {
      videoLayout.value = VideoLayout.small;
    }
  }

  void _fetchInfo() async {
    if (playlistId == null) return;
    final resp = await Api.fetchPlaylistInfo(playlistId!);
    if (resp != null) {
      info.value = resp;
    }
  }

  @override
  void onInit() {
    playlistId = Utils.asType<int>(Get.arguments?['playlistId']);
    // playlistId = 1;
    _fetchInfo();
    super.onInit();
  }
}
