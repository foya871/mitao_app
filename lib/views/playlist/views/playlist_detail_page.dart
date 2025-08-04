import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/assets.dart';
import '../../../assets/styles.dart';
import '../../../components/ImageView.dart';
import '../../../components/app_bar/extend_transparent_app_bar.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../components/circle_image.dart';
import '../../../components/divider/default_divider.dart';
import '../../../components/easy_button.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../model/playlist/playlist_models.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../../../utils/utils.dart';
import '../controllers/playlist_detail_page_controller.dart';

class PlaylistDetailPage extends GetView<PlaylistDetailPageController> {
  const PlaylistDetailPage({super.key});

  AppBar _buildAppBar() {
    return ExtendTransparentAppBar(
      title: Text(
        '播单详情',
        style: TextStyle(color: COLOR.white, fontSize: 16.w),
      ),
      backColor: COLOR.white,
    );
  }

  Widget _buildBg() {
    return ImageView(src: controller.info.value.coverImg);
  }

  Widget _buildCoverRow(VideoPlaylistInfoModel info) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            ImageView(
              src: info.coverImg,
              width: 114.w,
              height: 114.w,
              borderRadius: Styles.borderRadius.m,
            ),
            Positioned(
              bottom: 3.w,
              right: 6.w,
              child: Image.asset(
                'assets/player/play_tag.png',
                height: 16.w,
                width: 40.w,
              ),
            ),
            Positioned(
              top: 9.w,
              right: -11.5.w,
              child: Image.asset('assets/player/play_bg.png', height: 100.w),
            )
          ],
        ),
        SizedBox(width: 20.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 播单名
            Text(
              info.playlistName,
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10.w),
            // 用户头像和名字
            Row(
              children: [
                CircleImage.network(info.logo, size: 30.w),
                SizedBox(width: 5.w),
                Text(
                  info.nickName,
                  style: TextStyle(
                    color: const Color(0xffdbdbdb),
                    fontSize: 11.w,
                  ),
                )
              ],
            ).onOpaqueTap(
              () {
                final id = info.userId;
                Get.toBloggerDetail(userId: id);
              },
            ),
            SizedBox(height: 10.w),
            // 作品数量
            Row(
              children: [
                Image.asset(
                  'assets/player/play_num.png',
                  width: 12.w,
                  height: 12.w,
                ),
                SizedBox(width: 5.w),
                Text(
                  '作品数量：${Utils.numFmt(info.workNum, upper: true)}',
                  style: TextStyle(
                    color: const Color(0xffdbdbdb),
                    fontSize: 11.w,
                  ),
                )
              ],
            )
          ],
        )
      ],
    );
  }

  Widget _buildOperationRow(VideoPlaylistInfoModel info) {
    final textStyle = TextStyle(color: COLOR.white, fontSize: 12.w);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: [
        Row(
          children: [
            Row(
              children: [
                Image.asset(
                  info.like
                      ? 'assets/playlist/like_y.png'
                      : 'assets/playlist/like.png',
                  width: 23.7.w,
                  height: 19.4.w,
                ),
                SizedBox(width: 7.w),
                Text('赞', style: textStyle),
              ],
            ).onTap(controller.onTapLike),
            Row(
              children: [
                Image.asset(
                  'assets/playlist/comment.png',
                  width: 19.8.w,
                  height: 19.8.w,
                ),
                SizedBox(width: 7.w),
                Text('评论', style: textStyle),
              ],
            ).onTap(() => controller.onTapComment(info.commentNum)),
            Row(
              children: [
                Image.asset(
                  'assets/playlist/share.png',
                  width: 19.8.w,
                  height: 19.8.w,
                ),
                SizedBox(width: 7.w),
                Text('分享', style: textStyle),
              ],
            ).onTap(() => Get.toNamed(Routes.share)),
          ].joinWidth(35.w),
        ),
        EasyButton(
          info.favorite ? '已收藏' : '收藏',
          borderColor: info.favorite ? COLOR.white : null,
          backgroundColor:
              info.favorite ? Colors.transparent : const Color(0xfffa2440),
          borderRadius: Styles.borderRadius.xl,
          textStyle: TextStyle(
            color: COLOR.white,
            fontWeight: FontWeight.w500,
            fontSize: 14.w,
          ),
          onTap: controller.onTapFav,
        )
      ],
    );
  }

  Widget _buildHead() {
    return Obx(() {
      final info = controller.info.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCoverRow(info).marginLeft(20.w),
          SizedBox(height: 12.w),
          SizedBox(
            width: 1.sw,
            child: _buildOperationRow(info).marginHorizontal(20.w),
          ),
        ],
      );
    });
  }

  Widget _buildTabBar() {
    return TabBar(
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      labelColor: COLOR.hexColor('#D8201D'),
      unselectedLabelColor: COLOR.hexColor('#666666'),
      labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
      unselectedLabelStyle:
          TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
      dividerColor: Colors.transparent,
      indicator: EasyFixedIndicator(
        color: COLOR.hexColor('D8201D'),
        width: 10.w,
        height: 3.w,
      ),
      indicatorPadding: EdgeInsets.only(bottom: -3.w),
      padding: EdgeInsets.only(top: 5.w),
      indicatorColor: COLOR.hexColor('D8201D'),
      labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
      dividerHeight: 0,
      tabs: PlaylistDetailPageController.sortTabs.map((e) => Text(e)).toList(),
    );
  }

  Widget _buildLayout() {
    return Row(
      children: [
        Obx(
          () => Image.asset(
            controller.videoLayout.value == VideoLayout.small
                ? Assets.homeLayoutSmall
                : Assets.homeLayoutBig,
            width: 12.w,
            height: 11.w,
          ),
        ),
        SizedBox(width: 4.w),
        Text(
          '切换',
          style: TextStyle(
            color: Styles.color.greyBlackText,
            fontSize: Styles.fontSize.s,
          ),
        )
      ],
    ).onTap(controller.onTapLayout);
  }

  Widget _buildTabBarRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 280.w,
          child: _buildTabBar(),
        ),
        _buildLayout(),
      ],
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
        children: PlaylistDetailPageController.sortTabs.mapIndexed((i, e) {
      final tabKey = BaseRefreshTabIndexKey(i);
      return BaseRefreshTabWidget(
        controller,
        tabKey: tabKey,
        child: Container(
          color: COLOR.white,
          child: CustomScrollView(
            slivers: [
              Obx(() {
                final data = controller.getData<VideoBaseModel>(tabKey);
                final dataInited = controller.dataInited(tabKey);
                final layout = controller.videoLayout.value;
                return HeightedGridView.sliver(
                  crossAxisCount: layout == VideoLayout.big ? 1 : 2,
                  itemCount: data.length,
                  itemBuilder: (ctx, i) => layout == VideoLayout.big
                      ? VideoBaseCell.big(video: data[i])
                      : VideoBaseCell.small(video: data[i]),
                  noData: dataInited,
                  rowSepratorBuilder: (ctx, i) => SizedBox(height: 14.w),
                );
              }),
              SliverFillRemaining(child: Container(color: COLOR.white))
            ],
          ).baseMarginLtr,
        ),
      ).keepAlive;
    }).toList());
  }

  Widget _buildBody() {
    return DefaultTabController(
      length: PlaylistDetailPageController.sortTabs.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHead(),
          SizedBox(height: 12.w),
          Container(
            padding: EdgeInsets.only(
                top: 10.w, bottom: 10.w, left: 5.w, right: 14.w),
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: Styles.borderRadius.mTop,
            ),
            child: _buildTabBarRow(),
          ),
          DefaultDivider(
            thickness: 2.w,
            color: const Color(0xfff0f0f0),
          ),
          Expanded(child: _buildTabBarView())
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appBar = _buildAppBar();
    final topHeight =
        ScreenUtil().statusBarHeight + appBar.preferredSize.height;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          _buildBg(),
          Container(color: COLOR.black.withOpacity(0.5)),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
            child: SizedBox(
              width: double.infinity,
              height: 245.w,
            ),
          ),
          Positioned.fill(top: topHeight, child: _buildBody()),
        ],
      ),
    );
  }
}
