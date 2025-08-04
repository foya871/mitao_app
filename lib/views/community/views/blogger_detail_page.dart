import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/model/community/classify_model.dart';
import 'package:mitao_app/model/user/user_info_model.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/controllers/blogger_detail_page_controller.dart';
import 'package:mitao_app/views/community/views/Info_promotion_list_page.dart';
import 'package:mitao_app/views/community/views/blogger_short_video_list_page.dart';
import 'package:mitao_app/views/community/views/blogger_video_list_page.dart';
import 'package:mitao_app/views/community/views/blogger_video_vertical_classify_page.dart';
import 'package:mitao_app/views/community/views/community_list_page.dart';

import '../../../generate/app_image_path.dart';

class BloggerDetailPage extends StatefulWidget {
  const BloggerDetailPage({super.key});

  @override
  State createState() => _BloggerDetailPageState();
}

class _BloggerDetailPageState extends State<BloggerDetailPage> {
  final us = Get.find<UserService>();

  UserInfo get user => us.user;

  @override
  void initState() {
    Get.find<BloggerDetailPageController>().resetData();
    super.initState();
  }

  Widget _buildHeaderView(BloggerDetailPageController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(height: 40.w),
          Row(
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(85.w),
                child: ImageView(
                  src: controller.userInfo.logo ?? '',
                  width: 85.w,
                  height: 85.w,
                  defaultPlace: AppImagePath.icon_avatar,
                ),
              ),
              SizedBox(width: 13.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      controller.userInfo.nickName ?? '',
                      maxLines: 1,
                      softWrap: true,
                      textAlign: TextAlign.left,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.w,
                          fontWeight: FontWeight.w400),
                    ),
                    Text(
                      '用户ID：${controller.userInfo.userId ?? 0}',
                      maxLines: 1,
                      softWrap: true,
                      textAlign: TextAlign.left,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: COLOR.hexColor('#DBDBDB'),
                          fontSize: 11.w,
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.w),
          Text(
            controller.userInfo.personSign ?? '',
            maxLines: 1,
            softWrap: true,
            textAlign: TextAlign.left,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: COLOR.hexColor('#FFF3F4F5'),
                fontSize: 14.w,
                fontWeight: FontWeight.w400),
          ),
          SizedBox(height: 30.w),
          Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Text(
                          '${controller.userInfo.bu ?? 0}',
                          maxLines: 1,
                          softWrap: true,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.w,
                              fontWeight: FontWeight.w400),
                        ),
                        Text(
                          '粉丝',
                          maxLines: 1,
                          softWrap: true,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.w,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                    Container(
                      width: 1.w,
                      height: 16.w,
                      color: Colors.white,
                    ).baseMarginHorizontal,
                    Column(
                      children: <Widget>[
                        Text(
                          '${controller.userInfo.likedNum ?? 0}',
                          maxLines: 1,
                          softWrap: true,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.w,
                              fontWeight: FontWeight.w400),
                        ),
                        Text(
                          '获赞',
                          maxLines: 1,
                          softWrap: true,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.w,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                    Container(
                      width: 1.w,
                      height: 16.w,
                      color: Colors.white,
                    ).baseMarginHorizontal,
                    Column(
                      children: <Widget>[
                        Text(
                          '${controller.userInfo.ua ?? 0}',
                          maxLines: 1,
                          softWrap: true,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.w,
                              fontWeight: FontWeight.w400),
                        ),
                        Text(
                          '关注',
                          maxLines: 1,
                          softWrap: true,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.w,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Visibility(
                maintainSize: false,
                maintainAnimation: true,
                maintainState: true,
                maintainInteractivity: false,
                visible: user.userId != controller.userInfo.userId,
                child: Image.asset(
                  controller.userInfo.attentionHe == true
                      ? 'assets/community/icon_blogger_attention.png'
                      : 'assets/community/icon_blogger_attention_no.png',
                  width: 86.w,
                  height: 32.w,
                ).onOpaqueTap(() async => await controller.focus()),
              ),
            ],
          ),
          SizedBox(height: 15.w),
        ],
      ),
    );
  }

  Widget _buildTabBar(BloggerDetailPageController controller) {
    final tabs = controller.tabs
        .map((e) => Tab(text: e.name).marginOnly(left: 20.w, right: 20.w))
        .toList();
    final indicatorColor = Styles.color.primary;
    final fontSize = Styles.fontSize.lm;
    final unselectedColor = Styles.color.primaryText;
    final selectedStyle = TextStyle(
      color: indicatorColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return TabBar(
      controller: controller.tabController,
      tabAlignment: TabAlignment.center,
      tabs: tabs,
      labelStyle: selectedStyle,
      unselectedLabelStyle: unselectedStyle,
      isScrollable: true,
      dividerHeight: 0,
      indicator: EasyFixedIndicator(
        color: indicatorColor,
        width: 10.w,
        height: 3.w,
      ),
      indicatorPadding: EdgeInsets.only(bottom: 0.w),
      labelColor: indicatorColor,
      indicatorWeight: 1,
      labelPadding: EdgeInsets.only(right: 0.w),
    );
  }

  Widget initTemplate(
      ClassifyModel classify, BloggerDetailPageController controller) {
    if (classify.type == 1) {
      return InfoPromotionListPage(
        dataType: 2,
        userId: controller.userId,
        classifyId: '',
      );
    }
    if (classify.type == 2) {
      return BloggerVideoListPage(
        userId: controller.userId,
      ).paddingTop(14.w);
    }
    if (classify.type == 3) {
      return BloggerVideoVerticalClassifyPage(
        userId: controller.userId,
      ).paddingTop(14.w);
    }
    if (classify.type == 4) {
      return CommunityListPage(
        userId: controller.userId,
        hideTopView: true,
        topic: '',
        dataType: 1,
      );
    }
    if (classify.type == 5) {
      return BloggerShortVideoListPage(
        userId: controller.userId,
      ).paddingTop(14.w);
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BloggerDetailPageController>(
      builder: (_) {
        return Stack(
          children: <Widget>[
            ImageView(
              src: _.userInfo.logo ?? '',
              width: double.infinity,
              height: 315.w,
              fit: BoxFit.cover,
              defaultPlace: AppImagePath.icon_avatar_fill,
            ),
            ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 315.w,
                ),
              ),
            ),
            Container(
              color: COLOR.hexColor("#803C3C3C"),
              width: double.maxFinite,
              height: 315.w,
            ),
            SafeArea(
              bottom: false,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: _buildHeaderView(_),
                  ),
                  SliverToBoxAdapter(
                    child: Container(
                      height: MediaQuery.of(context).size.height,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.w),
                          topRight: Radius.circular(16.w),
                        ),
                      ),
                      child: Column(
                        children: <Widget>[
                          SizedBox(
                            height: 35.w,
                            child: _.tabs.isNotEmpty
                                ? _buildTabBar(_)
                                : const SizedBox.shrink(),
                          ).marginOnly(top: 25.w, bottom: 10.w),
                          Divider(
                            color: COLOR.color_F0F0F0,
                            height: 1.w,
                          ),
                          Expanded(
                            child: _.tabs.isNotEmpty
                                ? TabBarView(
                                    controller: _.tabController,
                                    children: _.tabs.map((e) {
                                      return initTemplate(e, _);
                                    }).toList(),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
