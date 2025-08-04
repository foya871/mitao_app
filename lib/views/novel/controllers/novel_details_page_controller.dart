import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/common_tag_model.dart';
import 'package:mitao_app/model/novel/novel_chapters_details_model.dart';
import 'package:mitao_app/model/novel/novel_details_model.dart';
import 'package:mitao_app/model/novel/novel_model.dart';
import 'package:mitao_app/utils/logger.dart';

class NovelDetailsPageController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final ScrollController novelContentScrollController = ScrollController();

  final getArguments = Get.arguments;
  var fictionId = 0.obs;
  var isFavorited = false.obs; //是否收藏
  final novelDetailsModel = NovelDetailsModel().obs;
  var novelChaptersDetailsModel = NovelChaptersDetailsModel().obs;
  RxList<NovelModel> recommends = <NovelModel>[].obs;
  RxList<CommonTagModel> tags = <CommonTagModel>[].obs;
  RxList<Chapters> chapters = <Chapters>[].obs;
  var currentChapter = 0.obs;
  var currentChapterFeeType = 0.obs;
  var novelContent = ''.obs;
  RxList<String> novelContents = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  initDatas() {
    fictionId.value = getArguments["fictionId"];
    initHttpDatas();
  }

  initHttpDatas() async {
    SmartDialog.showLoading(msg: '加载中...');
    await getNovelDetails();
    getNovelChapterDetails();
    getNovelRecommendations();
    SmartDialog.dismiss();
  }

  /// 小说详情
  getNovelDetails() async {
    final response = await Api.getNovelDetails(fictionId: fictionId.value);
    if (response != null) {
      novelDetailsModel.value = response;
      isFavorited.value = response.isLike ?? false;
      chapters.value = novelDetailsModel.value.chapters ?? [];
    }
  }

  /// 小说章节详情
  getNovelChapterDetails() async {
    novelContentScrollController.jumpTo(0);
    final chapter = chapters.value[currentChapter.value];
    final response = await Api.getNovelChapterDetails(
      fictionId: fictionId.value,
      chapterId: chapter.chapterId,
      chapterNum: chapter.chapterNum,
    );
    if (response != null) {
      novelChaptersDetailsModel.value = response;
      currentChapterFeeType.value = response.feeType ?? 0;
      tags.value = response.tagList ?? [];
      getNoveContent(novelChaptersDetailsModel.value.playPath ?? "");
    }
    SmartDialog.dismiss();
  }

  /// 根据小说章节获取小说内容
  getNoveContent(String fictionUrl) async {
    try {
      final response = await Dio().get(fictionUrl);
      if (response.statusCode == 200) {
        final _novelContent = response.data;
        novelContents.value = _splitText(_novelContent, 200);
      }
    } catch (e) {}
  }

  List<String> _splitText(String text, int chunkSize) {
    List<String> chunks = [];

    // 如果文本包含换行符，则按换行符分割
    if (text.contains('\n')) {
      chunks = text.split('\n');
    } else {
      // 否则，按指定字数分割
      for (int i = 0; i < text.length; i += chunkSize) {
        int end = (i + chunkSize < text.length) ? i + chunkSize : text.length;
        chunks.add(text.substring(i, end));
      }
    }

    // 重新计算每个段落，确保它们不超过指定字数
    List<String> finalChunks = [];
    for (String chunk in chunks) {
      if (chunk.length > chunkSize) {
        // 如果分割后的段落超过指定字数，再次按字数分割
        for (int i = 0; i < chunk.length; i += chunkSize) {
          int end =
              (i + chunkSize < chunk.length) ? i + chunkSize : chunk.length;
          finalChunks.add(chunk.substring(i, end));
        }
      } else {
        finalChunks.add(chunk);
      }
    }

    return finalChunks;
  }

  /// 根据小说推荐小说列表
  getNovelRecommendations() async {
    final response = await Api.getNovelRecommendations(
      fictionId: fictionId.value,
    );
    if (response != null) {
      recommends.value = response;
    }
  }

  /// 收藏/取消收藏 小说
  novelFavoriteOrCancel() async {
    SmartDialog.showLoading(msg: '操作中...');
    List<int> _fictionId = [fictionId.value];
    final response = await Api.novelFavoriteOrCancel(
        fictionId: _fictionId, isLike: isFavorited.value);
    SmartDialog.dismiss();
  }

  ///购买小说
  novelBuy() async {
    SmartDialog.showLoading(msg: '操作中...');
    try {
      final chapter = chapters.value[currentChapter.value];
      logger.d(chapter.chapterId);
      final response = await Api.novelBuy(
        chapterId: chapter.chapterId ?? 0,
        fictionId: fictionId.value,
      );
      getNovelChapterDetails();
      getNovelDetails();
    } catch (e) {
      logger.e(e);
    } finally {
      SmartDialog.dismiss();
    }
  }
}
