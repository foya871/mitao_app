import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/blogger/blogger_models.dart';
import 'package:mitao_app/model/community/community_model.dart';

class FollowedController extends GetxController {
  final bloggers = <BloggerModel>[].obs;
  final attentionCommunityList = <CommunityModel>[].obs;

  final EasyRefreshController refreshController = EasyRefreshController();
  var page = 1;

  fetchBloggerList() async {
    final resp = await Api.fetchBloggerList(
      hot: true,
      page: 1,
      pageSize: 6,
    );
    if (resp != null) {
      bloggers.value = resp;
    }
  }

  fetchAttentionCommunityList({required bool isRefresh}) async {
    if (isRefresh) page = 1;

    final resp = await Api.fetchAttentionList(
      page: page,
      pageSize: 20,
    );
    if (resp == null) {
      return;
    }
    page++;
    if (isRefresh) {
      attentionCommunityList.value = resp;
    } else {
      attentionCommunityList.addAll(resp);
    }
  }

  Future communityLike(int dynamicId, bool isLike) async {
    final resp = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (resp) {
      final index =
          attentionCommunityList.indexWhere((e) => e.dynamicId == dynamicId);
      if (index == -1) {
        return;
      }

      final community = attentionCommunityList[index];

      if (isLike == true) {
        community.realLikes = (community.realLikes! - 1);
      } else {
        community.realLikes = (community.realLikes! + 1);
      }
      community.isLike = !isLike;

      attentionCommunityList[index] = community;
    }
  }

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final resp = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    if (resp) {
      final index =
          attentionCommunityList.indexWhere((e) => e.dynamicId == dynamicId);
      if (index == -1) {
        return;
      }

      final community = attentionCommunityList[index];

      if (isFavorite == true) {
        community.realFavorites = (community.realFavorites! - 1);
      } else {
        community.realFavorites = (community.realFavorites! + 1);
      }
      community.isFavorite = !isFavorite;

      attentionCommunityList[index] = community;
    }
  }

  attentionUser(CommunityModel community) async {
    final resp = await Api.toogleAttentionUser(community.userId!,
        attention: community.isAttention);
    if (!resp) return;
    updateBloggerAttention(community);
  }

  void updateBloggerAttention(CommunityModel community) {
    final index = attentionCommunityList.indexWhere((item) {
      return item.userId == community.userId;
    });

    if (index >= 0) {
      final current = attentionCommunityList[index];
      current.isAttention = !(community.isAttention == true);
      attentionCommunityList[index] = current;
    }
  }

  onRefresh() {
    fetchBloggerList();
    fetchAttentionCommunityList(isRefresh: true);
  }

  @override
  void onInit() {
    super.onInit();
    fetchBloggerList();
    fetchAttentionCommunityList(isRefresh: true);
  }
}
