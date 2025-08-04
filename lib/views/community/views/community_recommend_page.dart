import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/components/ad_banner/insert_ad.dart';
import 'package:mitao_app/components/circle_image.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/model/community/community_ranking_model.dart';
import 'package:mitao_app/model/community/community_topic_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';
import 'package:mitao_app/views/community/views/community_ranking_list_page.dart';
import 'package:mitao_app/views/community/views/community_cell.dart';
import 'package:mitao_app/views/community/views/community_release_view.dart';
import 'package:mitao_app/views/community/views/hot_topic.dart';

class CommunityRecommendPage extends StatefulWidget {
  const CommunityRecommendPage({super.key});

  @override
  State createState() => _CommunityRecommendPageState();
}

class _CommunityRecommendPageState extends State<CommunityRecommendPage> {
  final refreshController = EasyRefreshController();
  late int _page = 1;
  late int _total = 0;
  late List<CommunityTopicModel> _topics = [];
  late List<CommunityModel> communityList = [];
  late List<CommunityModel> _hotRankList = [];
  CommunityModel communityHot01 = CommunityModel.fromJson({});
  CommunityModel communityHot02 = CommunityModel.fromJson({});
  CommunityModel communityHot03 = CommunityModel.fromJson({});
  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.COMMUNITY_COMICS);

  Future initHotList() async {
    try {
      final list = await httpInstance.get<CommunityTopicModel>(
          url: 'topic/hotList', complete: CommunityTopicModel.fromJson);
      if (list != null) {
        _topics = list;
        setState(() {});
      }

      final resp = await httpInstance.get<CommunityRankingModel>(
          url: 'community/dynamic/hotRankList',
          complete: CommunityRankingModel.fromJson,
          requestEntireModel: true);
      if (resp is CommunityRankingModel) {
        _total = resp.total ?? 0;
        _hotRankList = resp.data ?? [];
        if (_hotRankList.isNotEmpty) {
          if (_hotRankList.length == 1) {
            communityHot01 = _hotRankList[0];
          } else if (_hotRankList.length == 2) {
            communityHot01 = _hotRankList[0];
            communityHot02 = _hotRankList[1];
          } else if (_hotRankList.length >= 3) {
            communityHot01 = _hotRankList[0];
            communityHot02 = _hotRankList[1];
            communityHot03 = _hotRankList[2];
          }
        }
        setState(() {});
      }
    } catch (_) {}
  }

  Future<IndicatorResult> initListData(int page) async {
    final resp = await httpInstance.get<CommunityModel>(
        url: '/community/dynamic/list',
        queryMap: {
          'pageSize': 10,
          'loadType': 1,
          'page': _page,
        },
        complete: CommunityModel.fromJson);

    if (resp == null) {
      return IndicatorResult.fail;
    }
    setState(() {
      if (page == 1) {
        communityList = resp;
      } else {
        communityList.addAll(resp);
      }
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    initHotList();
    initListData(_page);
    super.initState();
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  Widget _buildHotTopicView() {
    return SliverPadding(
      padding: EdgeInsets.only(left: 14.w, right: 14.w),
      sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (_, index) => HotTopic(
              topic: _topics[index],
            ).onOpaqueTap(() {
              Get.toTopicDetail(name: _topics[index].name!);
            }),
            childCount: _topics.length,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 0.w,
              crossAxisSpacing: 0.w,
              childAspectRatio: 186 / 64)),
    );
  }

  Widget _buildHotView() {
    return Container(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: 44.w,
      ),
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/community/icon_community_hot.png'),
              fit: BoxFit.cover,
              filterQuality: FilterQuality.low)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            children: <Widget>[
              SizedBox(width: 18.w),
              Image.asset(
                'assets/community/icon_community_hot02.png',
                width: 15.w,
                height: 16.w,
              ),
              SizedBox(width: 6.w),
              Text(
                '今日帖子热榜',
                style: TextStyle(
                    color: COLOR.hexColor('#644016'),
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500),
              ),
              SizedBox(width: 6.w),
              Text(
                '$_total人正在参与',
                style: TextStyle(
                    color: COLOR.hexColor('#A06927'),
                    fontSize: 12.w,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              SizedBox(
                width: 70.w,
                child: Stack(
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.all(1.w),
                      width: 25.w,
                      height: 25.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: CircleImage.network(
                        communityHot01.logo ?? '',
                        size: 25.w,
                      ),
                    ),
                    Positioned(
                      left: 20.w,
                      child: Container(
                        padding: EdgeInsets.all(1.w),
                        width: 25.w,
                        height: 25.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: CircleImage.network(
                          communityHot02.logo ?? '',
                          size: 25.w,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 40.w,
                      child: Container(
                        padding: EdgeInsets.all(1.w),
                        width: 25.w,
                        height: 25.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: CircleImage.network(
                          communityHot03.logo ?? '',
                          size: 25.w,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: COLOR.hexColor('#AEAEAE'),
              ),
            ],
          ),
        ],
      ),
    ).onOpaqueTap(() {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => const CommunityRankingListPage()),
      );
    });
  }

  Widget _buildCommunityView() {
    return SliverList.builder(
        itemCount: communityList.isNotEmpty ? communityList.length : 1,
        itemBuilder: (context, index) {
          if (communityList.isNotEmpty) {
            if (index > 0 &&
                intervalNum > 0 &&
                (index + 1) % intervalNum == 0) {
              return Column(
                children: [
                  CommunityCell(
                    data: communityList[index],
                    hideTopView: false,
                  ).marginOnly(bottom: 20.w),
                  InsertAd(
                    adress: AdPlaceNameEnum.COMMUNITY_COMICS,
                  ),
                ],
              );
            }
            return CommunityCell(
              data: communityList[index],
              hideTopView: false,
              isAttentionType: true,
            );
          } else {
            return const NoData().marginOnly(top: 50.w);
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        EasyRefresh.builder(
          controller: refreshController,
          childBuilder: (context, physics) {
            return CustomScrollView(
              physics: physics,
              slivers: [
                SliverToBoxAdapter(
                  child: const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
                      .marginOnly(
                          left: 14.w, right: 14.w, top: 5.w, bottom: 18.w),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(left: 14.w, right: 14.w),
                    child: Column(
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              '热门圈子',
                              style: TextStyle(
                                  color: COLOR.hexColor('#333333'),
                                  fontSize: 18.w,
                                  fontWeight: FontWeight.w500),
                            ),
                            Row(children: [
                              Text(
                                '查看更多',
                                style: TextStyle(
                                    color: COLOR.hexColor('#999999'),
                                    fontSize: 13.w,
                                    fontWeight: FontWeight.w400),
                              ),
                              Icon(
                                Icons.chevron_right,
                                color: COLOR.hexColor('#999999'),
                              ),
                            ]).onOpaqueTap(() {
                              Get.toNamed(Routes.topic);
                            }),
                          ],
                        ),
                        SizedBox(height: 12.w),
                      ],
                    ),
                  ),
                ),
                _buildHotTopicView(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(left: 14.w, right: 14.w),
                    child: _buildHotView(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: <Widget>[
                      SizedBox(height: 20.w),
                      Divider(height: 2.w, color: COLOR.hexColor('#F0F0F0')),
                    ],
                  ),
                ),
                _buildCommunityView(),
              ],
            );
          },
          onRefresh: () async {
            _page = 1;
            return initListData(_page);
          },
          onLoad: () async {
            _page++;
            return initListData(_page);
          },
        ),
        const CommunityReleaseView(),
      ],
    );
  }
}
