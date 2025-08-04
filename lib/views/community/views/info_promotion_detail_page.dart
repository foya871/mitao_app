import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/ad_banner/insert_ad.dart';
import 'package:mitao_app/components/common_permission_alert.dart';
import 'package:mitao_app/components/easy_toast.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/info_promotion_content_model.dart';
import 'package:mitao_app/model/community/info_promotion_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/info_promotion_bottom_cell.dart';
import 'package:mitao_app/views/community/views/info_promotion_content_cell.dart';
import 'package:mitao_app/views/community/views/info_promotion_top_cell.dart';
import 'package:mitao_app/views/player/views/comment_list.dart';

import '../../../generate/app_image_path.dart';

class InfoPromotionDetailPage extends StatefulWidget {
  const InfoPromotionDetailPage({super.key});

  @override
  State createState() => _InfoPromotionDetailPageState();
}

class _InfoPromotionDetailPageState extends State<InfoPromotionDetailPage> {
  late int infoId;
  late InfoPromotionModel infoPromotion = InfoPromotionModel.fromJson({});
  late List<InfoPromotionContentModel> infoPromotionList = [];
  late List<InfoPromotionContentModel> infoPromotionList01 = [];
  late List<InfoPromotionContentModel> infoPromotionList02 = [];
  late List<String> pictures = [];
  late int? index = 0;
  late int? type = 1;

  Future getInfoPromotionInfo(int infoId) async {
    try {
      final s = await httpInstance.get(
          url: "infoPromotion/detail",
          queryMap: {
            'infoId': infoId,
          },
          complete: InfoPromotionModel.fromJson);
      if (s is InfoPromotionModel == false) {
        return;
      }
      setState(() {
        infoPromotion = s;
        infoPromotionList.clear();
        infoPromotionList01.clear();
        infoPromotionList02.clear();
        if (infoPromotion.contents != null) {
          for (int i = 0; i < infoPromotion.contents!.length; i++) {
            switch (infoPromotion.contents![i].type) {
              case 0:
                infoPromotionList01.add(InfoPromotionContentModel.addText(
                    0, infoPromotion.contents![i].text ?? ''));
                infoPromotionList02.add(InfoPromotionContentModel.addText(
                    0, infoPromotion.contents![i].text ?? ''));
                break;

              case 1:
                if (infoPromotion.contents![i].images != null) {
                  var images = infoPromotion.contents![i].images;
                  for (int i = 0; i < images!.length; i++) {
                    infoPromotionList01.add(
                        InfoPromotionContentModel.addImage(1, images[i] ?? ''));
                    infoPromotionList02.add(
                        InfoPromotionContentModel.addImage(1, images[i] ?? ''));
                    pictures.add(images[i] ?? '');
                  }
                }
                break;

              case 2:
                infoPromotionList01.add(InfoPromotionContentModel.addVideo(
                    2,
                    infoPromotion.contents![i].infoVideo!,
                    infoPromotion.infoId ?? 0));
                infoPromotionList02.add(InfoPromotionContentModel.addVideo(
                    2,
                    infoPromotion.contents![i].infoVideo!,
                    infoPromotion.infoId ?? 0));
                break;
            }
          }
        }

        if (infoPromotion.canWatch != true) {
          if (infoPromotionList01.length > 2) {
            infoPromotionList01 = infoPromotionList01.sublist(0, 2);
          }

          for (int i = 0; i < infoPromotionList01.length; i++) {
            if (infoPromotionList01[i].type == 1 ||
                infoPromotionList01[i].type == 2) {
              index = i;
              type = infoPromotionList01[i].type ?? 0;
            }
          }
          infoPromotionList.addAll(infoPromotionList01);
        } else {
          infoPromotionList.addAll(infoPromotionList02);
        }
      });
    } catch (_) {}
  }

  @override
  void initState() {
    if (Get.parameters.isNotEmpty) {
      infoId = int.tryParse(Get.parameters['infoId'] ?? '') ?? 0;
      getInfoPromotionInfo(infoId);
    }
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
      title: Text('帖子详情',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#333333"),
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          )),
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
      child: infoPromotionList.isNotEmpty
          ? Stack(
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    infoPromotionList[0].type == 0
                        ? TextView(text: infoPromotionList[0].text ?? '')
                            .paddingBottom(12.w)
                        : infoPromotionList[0].type == 1
                            ? Stack(
                                children: <Widget>[
                                  ClipRRect(
                                    borderRadius: Styles.borderRaidus.xs,
                                    child: ImageView(
                                      src: infoPromotionList[0].image ?? '',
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
                                      child: infoPromotion.infoMark == 1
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
                            : const SizedBox.shrink(),
                    if (infoPromotionList.length > 1)
                      infoPromotionList[1].type == 0
                          ? TextView(text: infoPromotionList[1].text ?? '')
                              .paddingBottom(12.w)
                          : infoPromotionList[1].type == 1
                              ? Stack(
                                  children: <Widget>[
                                    ClipRRect(
                                      borderRadius: Styles.borderRaidus.xs,
                                      child: ImageView(
                                        src: infoPromotionList[1].image ?? '',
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
                                        child: infoPromotion.infoMark == 1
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
                              : const SizedBox.shrink(),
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
                                  image: AssetImage(infoPromotion.infoMark == 1
                                      ? 'assets/community/icon_community_vip.png'
                                      : infoPromotion.infoMark == 2
                                          ? 'assets/community/icon_community_gold.png'
                                          : ''),
                                  fit: BoxFit.fill,
                                  filterQuality: FilterQuality.low)),
                          child: Center(
                            child: TextView(
                              text: infoPromotion.infoMark == 1
                                  ? ''
                                  : infoPromotion.infoMark == 2
                                      ? '支付${infoPromotion.price}金币观看'
                                      : '',
                              color: Colors.white,
                              fontSize: 16.w,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ).onOpaqueTap(() {
                          if (infoPromotion.infoMark == 1) {
                            _showDialog(1, '本帖子需要开通浅网会员', '');
                          } else if (infoPromotion.infoMark == 2) {
                            final userAssetsGold =
                                Get.find<UserService>().assets.gold ?? 0;
                            double price = infoPromotion.price ?? 0;
                            if (userAssetsGold < price) {
                              permission_alert(Get.context!,
                                  desc: "余额不足,请前往充值",
                                  oktitle: "去充值", okAction: () {
                                Get.toNamed(Routes.recharge);
                              });
                              return;
                            } else {
                              _showDialog(
                                  2, '购买完整帖子', '${infoPromotion.price}金币');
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
                          infoPromotion.infoMark == 1
                              ? _toVip()
                              : infoPromotion.infoMark == 2
                                  ? _buyInfoPromotion(infoPromotion.infoId ?? 0)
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

  void _toVip() {
    Get.toNamed(Routes.vip);
  }

  Future _buyInfoPromotion(int infoId) async {
    SmartDialog.showLoading();
    final resp = await Api.buyInfoPromotion(
      infoId: infoId,
    );
    if (resp) {
      setState(() {
        infoPromotion.canWatch = true;
        infoPromotion.infoMark = 0;
        infoPromotion.reasonType = 0;
        infoPromotionList.clear();
        infoPromotionList.addAll(infoPromotionList02);
        EasyToast.show('购买成功');
      });
    }
    SmartDialog.dismiss();
  }

  Widget _buildComment() {
    return SliverToBoxAdapter(
      child: Column(
        children: <Widget>[
          SizedBox(height: 20.w),
          Divider(color: COLOR.hexColor('F0F0F0'), height: 1.w),
          SizedBox(height: 15.w),
        ],
      ),
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: NestedScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          controller: ScrollController(),
          headerSliverBuilder: (context, bodyIsScrolled) {
            return <Widget>[
              SliverToBoxAdapter(
                child: Column(
                  children: <Widget>[
                    TextView(
                      text: infoPromotion.title ?? '',
                      color: COLOR.hexColor('#333333'),
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                    ).paddingBottom(15.w),
                    InfoPromotionTopCell(
                      data: infoPromotion,
                      showTime: true,
                    ),
                  ],
                ).baseMarginHorizontal.paddingVertical(20.w),
              ),
              infoPromotion.canWatch == true
                  ? SliverList.builder(
                      itemCount: infoPromotionList.length,
                      itemBuilder: (context, index) {
                        return InfoPromotionContentCell(
                          data: infoPromotionList[index],
                        ).onOpaqueTap(() {
                          if (infoPromotionList[index].type == 1) {
                            Get.toImageViewer(pictures);
                          }
                        });
                      })
                  : _buildCoverView(context),
              SliverToBoxAdapter(
                child: InfoPromotionBottomCell(
                  data: infoPromotion,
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
            type: CommentTypeEnumValue.infoPromotion,
            infoId: infoPromotion.infoId,
          )),
    );
  }
}
