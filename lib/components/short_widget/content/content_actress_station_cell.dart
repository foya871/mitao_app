import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/divider/default_divider.dart';

import '../../../assets/assets.dart';
import '../../../assets/styles.dart';
import '../../../http/api/api.dart';
import '../../../model/content_model.dart';
import '../../../model/video_actress_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/extension.dart';
import '../../base_refresh/base_data_keeper.dart';
import '../../base_refresh/base_refresh_page_counter.dart';
import '../../easy_button.dart';
import '../../get_builder.dart';
import 'content_actress_circle_portrait_cell.dart';
import 'content_actress_video_base_cell.dart';

const _pageSize = 5; // 5宫格
const _sortTypeMostPlayed = 1;

class _Controller extends GetxController
    with BaseRefreshPageCounter, BaseDataKeeper<VideoActressModel> {
  final ContentBaseModel model;
  _Controller(this.model);
  bool _noMore = false;
  // 换一换
  void onTapChange() async {
    if (_noMore) return;
    final resp = await Api.fetchContentActressVideos(
      contentId: model.contentId,
      page: page,
      pageSize: _pageSize,
      orderType: _sortTypeMostPlayed,
    );
    if (resp == null) return;

    if (resp.isEmpty) {
      // 最后一页没数据，不刷新
      _noMore = true;
      return;
    }

    setData(resp);
    incPage();
    update();
  }

  // 查看更多
  void onTapMore() => Get.toContentDetail(model.contentId);
}

class ContentActressStationCell extends StatelessWidget {
  final ContentActressStationModel model;
  // 整体padding
  final EdgeInsets? padding;
  // 中间的部分是否不受整体padding的影响
  final bool? bodyNoPadding;

  const ContentActressStationCell(this.model,
      {super.key, this.padding, this.bodyNoPadding});

  Widget _buildTitle(String title) {
    return Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: Styles.fontSize.m,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildTitleRow(String title, {required VoidCallback onTapMore}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildTitle(title),
        SizedBox(
          width: 20.w,
          child: Image.asset(Assets.iconRightArrow, width: 7.w, height: 14.w),
        ),
      ],
    ).onOpaqueTap(onTapMore);
  }

  Widget _buildVideoFive(_Controller _) {
    if (model.content == null) return const SizedBox.shrink();
    final content = model.content!;
    if (content.videos.isEmpty) return const SizedBox.shrink();
    var videos = [...content.videos];
    if (_.data.isNotEmpty) {
      videos = _.data;
    }
    final first = videos.removeAt(0);
    final slices = videos.slices(2).toList();
    slices.map(
      (s) => Row(
        children: s.map((e) => ContentActressVideoBaseCell.small(e)).toList(),
      ),
    );
    return Column(
      children: [
        ContentActressVideoBaseCell.big(first),
        ...slices.map(
          (s) => Row(
            children: s
                .map((e) => ContentActressVideoBaseCell.small(e))
                .toList()
                .joinWidth(8.w),
          ),
        ),
      ].joinHeight(12.w),
    );
  }

  Widget _buildButtons(_Controller _) {
    final buttonTextStyle = TextStyle(
      fontSize: Styles.fontSize.sm,
    );
    final buttonWidth = 148.w;
    final buttonBorderRadius = Styles.borderRaidus.xxl;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        EasyButton.child(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(Assets.iconPlayCircle, width: 19.w, height: 19.w),
              SizedBox(width: 11.w),
              Text('更多影片', style: buttonTextStyle),
            ],
          ),
          width: buttonWidth,
          height: 38.w,
          backgroundColor: Styles.color.lightBgColor,
          borderRadius: buttonBorderRadius,
          onTap: _.onTapMore,
        ),
        EasyButton.child(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(Assets.iconHuan, width: 19.w, height: 19.w),
              SizedBox(width: 11.w),
              Text('换一换', style: buttonTextStyle),
            ],
          ),
          width: buttonWidth,
          height: 38.w,
          borderColor: Styles.color.greyWhiteText,
          borderRadius: buttonBorderRadius,
          onTap: _.onTapChange,
        ),
      ],
    );
  }

  Widget _buildPortraitBlock(List<ContentPortraitModel> portraitList) {
    return SizedBox(
      height: 94.w,
      width: double.infinity,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: portraitList.length,
        itemBuilder: (ctx, i) =>
            ContentActressCirclePortraitCell(portraitList[i]),
        separatorBuilder: (ctx, i) => SizedBox(width: 16.w),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = padding ?? EdgeInsets.zero;
    if (model.type == ContentActressStationType.video5 &&
        model.content != null) {
      return LocalGetBuilder(
        init: _Controller(model.content!),
        builder: (_) {
          return Column(
            children: [
              Padding(
                padding: p,
                child: _buildTitleRow(
                  model.content!.contentName,
                  onTapMore: _.onTapMore,
                ),
              ),
              SizedBox(height: 12.w),
              Padding(
                padding: (bodyNoPadding ?? false) ? EdgeInsets.zero : p,
                child: _buildVideoFive(_),
              ),
              SizedBox(height: 16.w),
              Padding(
                padding: p,
                child: _buildButtons(_).paddingSymmetric(horizontal: 17.w),
              )
            ],
          );
        },
      );
    } else if (model.type == ContentActressStationType.portraitBlock &&
        model.portraitBlock != null) {
      return Column(
        children: [
          Padding(
            padding: p,
            child: _buildTitleRow(
              model.portraitBlock!.title,
              onTapMore: () => Get.toNamed(Routes.contentWh),
            ),
          ),
          SizedBox(height: 14.w),
          Padding(
            padding: (bodyNoPadding ?? true) ? EdgeInsets.zero : p,
            child: _buildPortraitBlock(model.portraitBlock!.portraitList),
          ),
          SizedBox(height: 20.w),
          Padding(padding: p, child: const DefaultDivider()),
        ],
      );
    }
    return const SizedBox.shrink();
  }
}
