import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/ad_banner/insert_ad.dart';
import 'package:mitao_app/components/base_page/base_loading_widget.dart';
import 'package:mitao_app/components/common_permission_alert.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/community_info_model.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/community_bottom_cell.dart';
import 'package:mitao_app/views/community/views/community_info_cell.dart';
import 'package:mitao_app/views/community/views/community_top_cell.dart';
import 'package:mitao_app/views/player/views/comment_list.dart';

import '../../../generate/app_image_path.dart';

class CommunityDetailPage extends StatefulWidget {
  const CommunityDetailPage({super.key});

  @override
  State createState() => _CommunityDetailPageState();
}

class _CommunityDetailPageState extends State<CommunityDetailPage> {
  late int dynamicId;
  late CommunityModel community = CommunityModel.fromJson({});
  late List<CommunityInfoModel> communityInfoList = [];
  late List<CommunityInfoModel> communityInfoList01 = [];
  late List<CommunityInfoModel> communityInfoList02 = [];
  var pictures = <String>[];
  late int? index = 0;
  late int? type = 1;
  final GlobalKey<PlayerCommentsState> _playCommentListKey = GlobalKey();

  Future getDynamicInfo() async {
    if (Get.parameters.isEmpty) {
      return;
    }

    dynamicId = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;

    try {
      final s = await httpInstance.get(
          url: "community/dynamic/dynamicInfo",
          queryMap: {
            'dynamicId': dynamicId,
          },
          complete: CommunityModel.fromJson);
      if (s is CommunityModel == false) {
        return;
      }
      setState(() {
        community = s;
        communityInfoList.clear();
        communityInfoList01.clear();
        communityInfoList02.clear();

        if (community.contents != null) {
          for (int i = 0; i < community.contents!.length; i++) {
            switch (community.contents![i].type) {
              case 0:
                communityInfoList01.add(CommunityInfoModel.addText(
                    0, community.contents![i].text ?? ''));
                communityInfoList02.add(CommunityInfoModel.addText(
                    0, community.contents![i].text ?? ''));
                break;

              case 1:
                if (community.contents![i].images != null) {
                  var images = community.contents![i].images;
                  for (int i = 0; i < images!.length; i++) {
                    communityInfoList01
                        .add(CommunityInfoModel.addImage(1, images[i] ?? ''));
                    communityInfoList02
                        .add(CommunityInfoModel.addImage(1, images[i] ?? ''));
                  }
                  pictures = images;
                }
                break;

              case 2:
                communityInfoList01.add(CommunityInfoModel.addVideo(
                    2, community.contents![i].video!));
                communityInfoList02.add(CommunityInfoModel.addVideo(
                    2, community.contents![i].video!));
                break;
            }
          }
        }

        if (community.canWatch != true) {
          if (communityInfoList01.length > 2) {
            communityInfoList01 = communityInfoList01.sublist(0, 2);
          }

          for (int i = 0; i < communityInfoList01.length; i++) {
            if (communityInfoList01[i].dataType == 1 ||
                communityInfoList01[i].dataType == 2) {
              index = i;
              type = communityInfoList01[i].dataType ?? 0;
            }
          }
          communityInfoList.addAll(communityInfoList01);
        } else {
          communityInfoList.addAll(communityInfoList02);
        }
      });
    } catch (_) {}
  }

  Future _buyDynamic(int dynamicId) async {
    SmartDialog.showLoading();
    final resp = await Api.buyCommunity(
      dynamicId: dynamicId,
    );
    if (resp) {
      setState(() {
        community.canWatch = true;
        community.reasonType = 0;
        communityInfoList.clear();
        communityInfoList.addAll(communityInfoList02);
        EasyToast.show('购买成功');
      });
    }
    SmartDialog.dismiss();
  }

  void _toVip(BuildContext context) {
    Get.toNamed(Routes.vip);
  }

  @override
  void initState() {
    getDynamicInfo();
    super.initState();
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Container(
        padding: EdgeInsets.all(20.w),
        child: Image.asset(
          AppImagePath.images_icons_base_ic_back_grey,
          width: 9.w,
          height: 16.w,
        ),
      ).onOpaqueTap(() {
        onBackClick(context);
      }),
      title: TextView(
        text: '帖子详情',
        color: COLOR.hexColor("#333333"),
        fontSize: 16.w,
        fontWeight: FontWeight.w500,
      ),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.w),
        child: Container(
          height: 1.w,
          color: COLOR.hexColor("#F0F0F0"),
        ),
      ),
    );
  }

  Widget _buildCoverView(BuildContext context) {
    return SliverToBoxAdapter(
      child: communityInfoList.isNotEmpty
          ? Stack(
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    communityInfoList[0].dataType == 0
                        ? TextView(text: communityInfoList[0].text ?? '')
                            .paddingBottom(12.w)
                        : communityInfoList[0].dataType == 1
                            ? Stack(
                                children: <Widget>[
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular((10)),
                                    child: ImageView(
                                      src: communityInfoList[0].image ?? '',
                                      fit: BoxFit.contain,
                                    ),
                                  ).paddingBottom(12.w),
                                  Positioned(
                                    top: 10,
                                    left: 10,
                                    child: Visibility(
                                      maintainSize: false,
                                      maintainAnimation: true,
                                      maintainState: true,
                                      maintainInteractivity: false,
                                      visible: index == 0 && type == 1,
                                      child: community.reasonType == 1
                                          ? Image.asset(
                                              'assets/community/icon_vip.png',
                                              width: 30.w,
                                              height: 23.w,
                                            )
                                          : Image.asset(
                                              'assets/community/icon_gold.png',
                                              width: 30.w,
                                              height: 30.w,
                                            ),
                                    ),
                                  ),
                                ],
                              )
                            : Stack(
                                children: <Widget>[
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular((10)),
                                    child: ImageView(
                                      src: communityInfoList[0]
                                              .video
                                              ?.coverImg ??
                                          '',
                                      width: MediaQuery.of(context).size.width,
                                      height: 186.w,
                                    ),
                                  ),
                                  Positioned(
                                    left: 0,
                                    top: 0,
                                    right: 0,
                                    bottom: 0,
                                    child: Center(
                                      child: Image.asset(
                                        'assets/engagement/icon_video_play.png',
                                        width: 39.w,
                                        height: 39.w,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 10,
                                    left: 10,
                                    child: Visibility(
                                      maintainSize: false,
                                      maintainAnimation: true,
                                      maintainState: true,
                                      maintainInteractivity: false,
                                      visible: index == 0 && type == 2,
                                      child: community.reasonType == 1
                                          ? Image.asset(
                                              'assets/community/icon_vip.png',
                                              width: 30.w,
                                              height: 23.w,
                                            )
                                          : Image.asset(
                                              'assets/community/icon_gold.png',
                                              width: 30.w,
                                              height: 30.w,
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                    if (communityInfoList.length > 1)
                      communityInfoList[1].dataType == 0
                          ? TextView(text: communityInfoList[1].text ?? '')
                              .paddingBottom(12.w)
                          : communityInfoList[1].dataType == 1
                              ? Stack(
                                  children: <Widget>[
                                    ClipRRect(
                                      borderRadius: Styles.borderRaidus.xs,
                                      child: ImageView(
                                        src: communityInfoList[1].image ?? '',
                                        width:
                                            MediaQuery.of(context).size.width,
                                        height:
                                            MediaQuery.of(context).size.width,
                                        fit: BoxFit.cover,
                                      ),
                                    ).paddingBottom(12.w),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Visibility(
                                        maintainSize: false,
                                        maintainAnimation: true,
                                        maintainState: true,
                                        maintainInteractivity: false,
                                        visible: index == 1 && type == 1,
                                        child: community.reasonType == 1
                                            ? Image.asset(
                                                'assets/community/icon_vip.png',
                                                width: 30.w,
                                                height: 23.w,
                                              )
                                            : Image.asset(
                                                'assets/community/icon_gold.png',
                                                width: 30.w,
                                                height: 30.w,
                                              ),
                                      ),
                                    ),
                                  ],
                                )
                              : Stack(
                                  children: <Widget>[
                                    ClipRRect(
                                      borderRadius: Styles.borderRaidus.xs,
                                      child: ImageView(
                                        src: communityInfoList[1]
                                                .video
                                                ?.coverImg ??
                                            '',
                                        width:
                                            MediaQuery.of(context).size.width,
                                        height: 186.w,
                                      ),
                                    ),
                                    Positioned(
                                      left: 0,
                                      top: 0,
                                      right: 0,
                                      bottom: 0,
                                      child: Center(
                                        child: Image.asset(
                                          'assets/engagement/icon_video_play.png',
                                          width: 39.w,
                                          height: 39.w,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Visibility(
                                        maintainSize: false,
                                        maintainAnimation: true,
                                        maintainState: true,
                                        maintainInteractivity: false,
                                        visible: index == 1 && type == 2,
                                        child: community.reasonType == 1
                                            ? Image.asset(
                                                'assets/community/icon_vip.png',
                                                width: 30.w,
                                                height: 23.w,
                                              )
                                            : Image.asset(
                                                'assets/community/icon_gold.png',
                                                width: 30.w,
                                                height: 30.w,
                                              ),
                                      ),
                                    ),
                                  ],
                                ),
                  ],
                ),
                Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(4.r),
                        bottomRight: Radius.circular(4.r),
                      ),
                      child: Image(
                        image: const AssetImage(
                            'assets/community/icon_community_shadow.png'),
                        width: MediaQuery.of(context).size.width,
                        height: 70.w,
                        fit: BoxFit.cover,
                      ),
                    )),
                Positioned(
                    left: 0,
                    right: 0,
                    bottom: 15,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          width: 160.w,
                          height: 36.w,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(community.reasonType == 1
                                      ? 'assets/community/icon_community_vip.png'
                                      : community.reasonType == 2
                                          ? 'assets/community/icon_community_gold.png'
                                          : ''),
                                  fit: BoxFit.fill,
                                  filterQuality: FilterQuality.low)),
                          child: Center(
                            child: TextView(
                              text: community.reasonType == 1
                                  ? ''
                                  : community.reasonType == 2
                                      ? '支付${community.price}金币观看'
                                      : '',
                              color: Colors.white,
                              fontSize: 16.w,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ).onOpaqueTap(() {
                          if (community.reasonType == 1) {
                            _showDialog(1, '本帖子需要开通浅网会员', '');
                          } else if (community.reasonType == 2) {
                            final userAssetsGold =
                                Get.find<UserService>().assets.gold ?? 0;
                            double price = community.price ?? 0;
                            if (userAssetsGold < price) {
                              permission_alert(Get.context!,
                                  desc: "余额不足,请前往充值",
                                  oktitle: "去充值", okAction: () {
                                Get.toNamed(Routes.recharge);
                              });
                              return;
                            } else {
                              _showDialog(2, '购买完整帖子', '${community.price}金币');
                            }
                          }
                        }),
                      ],
                    )),
              ],
            ).baseMarginHorizontal
          : const SizedBox.shrink(),
    );
  }

  Widget _buildTagsView() {
    return SliverToBoxAdapter(
      child: community.topic != null && community.topic != ''
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      height: 22.w,
                      decoration: BoxDecoration(
                        color: COLOR.hexColor('#FFE5E5'),
                        borderRadius: BorderRadius.circular((4)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          SizedBox(width: 6.w),
                          Image.asset(
                            'assets/community/icon_community_label.png',
                            width: 12.w,
                            height: 12.w,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            community.topic ?? '',
                            maxLines: 1,
                            style: TextStyle(
                              color: COLOR.hexColor('#FF4340'),
                              fontSize: 11.w,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(width: 6.w),
                        ],
                      ),
                    ),
                  ],
                ).onOpaqueTap(() {
                  Get.toTopicDetail(name: community.topic!);
                }),
                SizedBox(height: 20.w),
              ],
            ).basePaddingHorizontal.paddingTop(10.w)
          : const SizedBox.shrink(),
    );
  }

  Widget _buildComment() {
    return SliverToBoxAdapter(
      child: Column(
        children: <Widget>[
          Divider(color: COLOR.hexColor('F0F0F0'), height: 1.w)
              .marginOnly(top: 20.w, bottom: 15.w),
        ],
      ),
    );
  }

  Future _showDialog(int type, String content, String price) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.w),
          ),
          backgroundColor: Colors.white,
          child: SizedBox(
            height: 212.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                TextView(
                  text: '温馨提示',
                  color: COLOR.hexColor('#333333'),
                  fontSize: 16.w,
                  fontWeight: FontWeight.w500,
                ).marginOnly(top: 15.w),
                Divider(
                  color: COLOR.hexColor('#F0F0F0'),
                  height: 1.w,
                ).marginOnly(top: 15.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    type == 1
                        ? TextView(
                            text: content,
                            color: COLOR.hexColor('#333333'),
                            fontSize: 16.w,
                            fontWeight: FontWeight.w500,
                          ).marginOnly(top: 10.w)
                        : Text.rich(
                            TextSpan(
                              children: <InlineSpan>[
                                TextSpan(
                                    text: price,
                                    style: TextStyle(
                                      color: COLOR.hexColor('#F40302'),
                                      fontSize: 16.w,
                                      fontWeight: FontWeight.w500,
                                    )),
                                TextSpan(
                                    text: content,
                                    style: TextStyle(
                                      color: COLOR.hexColor('#333333'),
                                      fontSize: 16.w,
                                      fontWeight: FontWeight.w500,
                                    )),
                              ],
                            ),
                          ),
                    TextView(
                      text: type == 1 ? '升级会员即可永久查看' : '购买之后即可永久查看',
                      color: COLOR.hexColor('#333333'),
                      fontSize: 14.w,
                      fontWeight: FontWeight.w400,
                    ).marginOnly(top: 10.w),
                    Row(
                      children: <Widget>[
                        Container(
                          width: 112.w,
                          height: 36.w,
                          decoration: const BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(
                                      'assets/community/icon_dialog_cancel.png'),
                                  fit: BoxFit.fill,
                                  filterQuality: FilterQuality.low)),
                          child: Center(
                            child: TextView(
                              text: '稍后再说',
                              color: COLOR.color_666666,
                              fontSize: 16.w,
                              fontWeight: FontWeight.w400,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ).marginOnly(right: 20.w).onOpaqueTap(() {
                          Navigator.pop(context);
                        }),
                        Container(
                          width: 112.w,
                          height: 36.w,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(type == 1
                                      ? 'assets/community/icon_community_vip.png'
                                      : 'assets/community/icon_community_gold.png'),
                                  fit: BoxFit.fill,
                                  filterQuality: FilterQuality.low)),
                          child: Center(
                            child: TextView(
                              text: type == 1 ? '' : '立即支付',
                              color: COLOR.white,
                              fontSize: 16.w,
                              fontWeight: FontWeight.w400,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ).onOpaqueTap(() async {
                          Navigator.pop(context);
                          community.reasonType == 1
                              ? _toVip(context)
                              : community.reasonType == 2
                                  ? _buyDynamic(community.dynamicId ?? 0)
                                  : EasyToast.show('查看完整版');
                        }),
                      ],
                    ).marginOnly(
                        left: 20.w, top: 30.w, right: 20.w, bottom: 15.w),
                  ],
                ).paddingHorizontal(13.w).paddingTop(10.w),
              ],
            ),
          ),
        );
      },
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: community.dynamicId != 0
          ? EasyRefresh(
              onRefresh: () {
                getDynamicInfo();
                _playCommentListKey.currentState?.onRefreshComments();
              },
              onLoad: () {
                _playCommentListKey.currentState?.onLoadComments();
              },
              child: NestedScrollView(
                floatHeaderSlivers: true,
                physics: const AlwaysScrollableScrollPhysics(),
                controller: ScrollController(),
                headerSliverBuilder: (context, bodyIsScrolled) {
                  return <Widget>[
                    SliverToBoxAdapter(
                      child: CommunityTopCell(
                        data: community,
                        showTime: true,
                      ).marginOnly(
                          left: 14.w, top: 20.w, right: 14.w, bottom: 14.w),
                    ),
                    community.canWatch == true
                        ? SliverList.builder(
                            itemCount: communityInfoList.length,
                            itemBuilder: (context, index) {
                              return CommunityInfoCell(
                                data: communityInfoList[index],
                              ).onOpaqueTap(() {
                                if (communityInfoList[index].dataType == 1) {
                                  Get.toImageViewer(pictures);
                                }
                              });
                            })
                        : _buildCoverView(context),
                    _buildTagsView(),
                    SliverToBoxAdapter(
                      child: CommunityBottomCell(
                        data: community,
                      ).baseMarginHorizontal,
                    ),
                    SliverToBoxAdapter(
                      child: InsertAd(
                        adress: AdPlaceNameEnum.COMMUNITY_COMICS,
                      ).marginOnly(left: 14.w, top: 14.w, right: 14.w),
                    ),
                    _buildComment(),
                  ];
                },
                body: PlayCommentList(
                  key: _playCommentListKey,
                  type: CommentTypeEnumValue.circle,
                  dynamicId: community.dynamicId,
                ),
              ),
            )
          : const BaseLoadingWidget(),
    );
  }
}
