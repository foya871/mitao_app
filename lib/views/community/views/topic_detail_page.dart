import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:mitao_app/views/community/controllers/topic_detail_page_controller.dart';
import 'package:mitao_app/views/community/views/community_list_page.dart';
import 'package:mitao_app/views/community/views/community_release_view.dart';

import '../../../generate/app_image_path.dart';

const tabs = [Tab(text: '最新'), Tab(text: '精华')];

class TopicDetailPage extends StatefulWidget {
  const TopicDetailPage({super.key});

  @override
  State createState() => _TopicDetailPageState();
}

class _TopicDetailPageState extends State<TopicDetailPage>
    with SingleTickerProviderStateMixin {
  final List<String> _tabs = ['最新', '精华'];
  late TabController tabController =
      TabController(length: _tabs.length, vsync: this);

  @override
  void initState() {
    Get.find<TopicDetailPageController>().resetData();
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  Widget _buildTabBar() {
    final tabs = _tabs
        .map((e) => Tab(text: e).marginOnly(left: 60.w, right: 60.w))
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
      controller: tabController,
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
      indicatorPadding: EdgeInsets.only(bottom: 6.w),
      labelColor: indicatorColor,
      indicatorWeight: 1,
      labelPadding: EdgeInsets.only(right: 0.w),
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TopicDetailPageController>(
      builder: (_) {
        return Container(
          color: Colors.white,
          child: Stack(
            children: <Widget>[
              ImageView(
                src: _.communityTopic.logo ?? '',
                width: double.infinity,
                height: 245.w,
                fit: BoxFit.cover,
              ),
              ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 245.w,
                  ),
                ),
              ),
              Container(
                color: COLOR.hexColor("#803C3C3C"),
                width: double.maxFinite,
                height: 245.w,
              ),
              Column(
                children: <Widget>[
                  AppBar(
                    leading: Container(
                      padding: EdgeInsets.all(20.w),
                      child: Image.asset(
                        AppImagePath.images_icons_base_ic_back_white,
                        width: 9.w,
                        height: 16.w,
                      ),
                    ).onOpaqueTap(() {
                      onBackClick(context);
                    }),
                    backgroundColor: Colors.white.withAlpha(0),
                    flexibleSpace: Container(
                      color: Colors.transparent,
                    ),
                    elevation: 0,
                  ),
                  Expanded(
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: <Widget>[
                        SliverToBoxAdapter(
                          child: Row(
                            children: <Widget>[
                              ImageView(
                                src: _.communityTopic.logo ?? '',
                                width: 80.w,
                                height: 80.w,
                                borderRadius: Styles.borderRaidus.m,
                              ).marginOnly(left: 14.w, right: 6.w),
                              // Stack(
                              //   children: [
                              //     Positioned.fill(child: ),
                              //     Positioned(child: SizedBox(
                              //       child:
                              //     ))
                              //   ],
                              // )
                              Expanded(
                                  child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    _.communityTopic.name ?? '',
                                    maxLines: 1,
                                    textAlign: TextAlign.left,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.w,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  Row(
                                    children: <Widget>[
                                      Text(
                                        '${_.communityTopic.postNum ?? 0}帖子',
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 11.w,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(width: 10.w),
                                      Text(
                                        '${Utils.numFmtCh(_.communityTopic.participate ?? 0)}人参与',
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 11.w,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 13.w),
                                  Text(
                                    _.communityTopic.introduction ?? '',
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
                              )),
                              Container(
                                height: 23.w,
                                padding: EdgeInsets.symmetric(horizontal: 14.w),
                                decoration: BoxDecoration(
                                    color: _.communityTopic.subscribe == false
                                        ? COLOR.color_D8201D
                                        : const Color(0xff999999),
                                    borderRadius: BorderRadius.circular(20.w)),
                                alignment: Alignment.center,
                                child: Text(
                                  _.communityTopic.subscribe == true
                                      ? "已加入"
                                      : "加入圈子",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12.sp,
                                      height: 1),
                                ),
                              )
                                  .onOpaqueTap(() => _.subscribeTopicOrNot())
                                  .marginOnly(right: 14.w),
                            ],
                          ).marginOnly(bottom: 20.w),
                        ),
                        SliverToBoxAdapter(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.w),
                                topRight: Radius.circular(16.w),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                _buildTabBar()
                                    .marginOnly(top: 10.w, bottom: 5.w),
                                Divider(
                                  color: COLOR.color_F0F0F0,
                                  height: 1.w,
                                )
                              ],
                            ),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Container(
                            height: 600,
                            color: Colors.white,
                            child: TabBarView(
                              controller: tabController,
                              children: <Widget>[
                                CommunityListPage(
                                  userId: 0,
                                  hideTopView: false,
                                  topic: _.topic,
                                  dataType: 3,
                                ),
                                CommunityListPage(
                                  userId: 0,
                                  hideTopView: false,
                                  topic: _.topic,
                                  dataType: 2,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const CommunityReleaseView(),
            ],
          ),
        );
      },
    );
  }
}
