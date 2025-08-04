import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/community_model.dart';

class LikedCommunityController extends GetxController {
  final PagingController<int, CommunityModel> pagingController =
      PagingController(firstPageKey: 1);

  final list = <CommunityModel>[].obs;
  int page = 1;
  final _pageSize = 20;

  fetchLikedList(int pageKey) async {
    final resp = await Api.fetchLikedList(page, 20);
    final isLastPage = resp.length < _pageSize;
    if (isLastPage) {
      pagingController.appendLastPage(resp);
    } else {
      final nextPageKey = pageKey + 1;
      pagingController.appendPage(resp, nextPageKey as int?);
    }
  }

  Future communityLike(int dynamicId, bool isLike) async {
    final resp = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (resp) {
      final index = pagingController.itemList!
          .indexWhere((e) => e.dynamicId == dynamicId);
      if (index == -1) {
        return;
      }

      final community = pagingController.itemList![index];

      if (isLike == true) {
        community.realLikes = (community.realLikes! - 1);
      } else {
        community.realLikes = (community.realLikes! + 1);
      }
      community.isLike = !isLike;

      pagingController.itemList?[index] = community;
    }
  }

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final resp = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    if (resp) {
      final index = pagingController.itemList!
          .indexWhere((e) => e.dynamicId == dynamicId);
      if (index == -1) {
        return;
      }

      final community = pagingController.itemList![index];

      if (isFavorite == true) {
        community.realFavorites = (community.realFavorites! - 1);
      } else {
        community.realFavorites = (community.realFavorites! + 1);
      }
      community.isFavorite = !isFavorite;

      pagingController.itemList?[index] = community;
    }
  }

  attentionUser(CommunityModel community) async {
    final resp = await Api.toogleAttentionUser(community.userId!,
        attention: community.isAttention);
    if (!resp) return;
    updateBloggerAttention(community);
  }

  void updateBloggerAttention(CommunityModel community) {
    final currentItems = pagingController.itemList;
    if (currentItems == null) return;

    final index = currentItems.indexWhere((item) {
      return item.userId == community.userId;
    });

    if (index >= 0) {
      final updatedItems = List<CommunityModel>.from(currentItems);
      final blogger = currentItems[index];
      blogger.isAttention = !(community.isAttention == true);
      updatedItems[index] = blogger;

      // 替换页面数据，注意保留分页状态
      pagingController.value = PagingState(
        itemList: updatedItems,
        nextPageKey: page,
        error: null,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      fetchLikedList(pageKey);
    });
  }
}
