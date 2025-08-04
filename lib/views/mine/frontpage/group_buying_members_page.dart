import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/mine/frontpage/controller/group_members_controller.dart';

import '../../../../assets/assets.dart';
import '../../../../assets/styles.dart';
import '../../../../model/mine/group_members_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';

class GroupBuyMembersPage extends StatelessWidget {
  const GroupBuyMembersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    void onBackClick() {
      Navigator.pop(context);
    }

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        leading: IconButton(
          iconSize: 20.w,
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.grey,
          ),
          onPressed: () => onBackClick(),
        ),
        title: Text("拼团购会员",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor('#333333'),
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            )),
        centerTitle: true,
        actions: [
          Container(
            padding: EdgeInsets.all(15.w),
            child: Text(
              "拼团记录",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: COLOR.hexColor("#666666"),
                fontSize: 14.w,
                fontWeight: FontWeight.w600,
              ),
            ),
          ).onOpaqueTap(() {
            Get.toNamed(Routes.groupbuymemberssuccesspage);
          }),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            decoration: BoxDecoration(
              border:
                  Border(bottom: BorderSide(color: COLOR.hexColor("#F0F0F0"))),
            ),
          ),
        ),
      ),
      body: const GroupMembersChild(),
    );
  }
}

class GroupMembersChild extends StatefulWidget {
  const GroupMembersChild({super.key});

  @override
  State<StatefulWidget> createState() => _GroupMembersChildState();
}

class _GroupMembersChildState extends State<GroupMembersChild> {
  final memberController = Get.find<GroupMembersController>();

  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      memberController,
      child: _buildContent(),
    );
  }

  Widget _buildContent() {
    return Obx(() => Container(
          padding:
              EdgeInsets.only(left: 10.w, right: 10.w, top: 15.w, bottom: 15.w),
          child: CustomScrollView(
            slivers: <Widget>[
              SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                return memberController.list.value.isNotEmpty
                    ? _buildImgText(memberController.list.value[index])
                    : const NoData().marginOnly(top: 200.w);
              },
                      childCount: memberController.list.value.isNotEmpty
                          ? memberController.list.value.length
                          : 1)),
            ],
          ),
        ));
  }

  Widget _buildImgText(GroupMembersModel model) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 130.w,
          child: Flex(
            direction: Axis.horizontal,
            children: [
              AspectRatio(
                aspectRatio: 107 / 130,
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  child: Stack(
                    children: [
                      ImageView(src: model.coverImg ?? ''),
                      Visibility(
                          visible: model.status == 1,
                          child: Container(
                            color: COLOR.hexColor('4DFFFFFF'),
                          )),
                      Visibility(
                          visible: model.status == 1,
                          child: Image.asset('assets/mine/img_buying_done.png',
                              width: 78.w, height: 78.w)),
                    ],
                  ),
                ),
              ),
              Padding(padding: EdgeInsets.only(left: 8.w)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flex(
                      direction: Axis.horizontal,
                      children: [
                        Container(
                          width: 45.w,
                          height: 21.w,
                          decoration: BoxDecoration(
                            color: COLOR.hexColor('#F52443'),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              '${model.limitGroup}人团',
                              style: TextStyle(
                                  color: COLOR.hexColor('#ffffff'),
                                  fontSize: 12.w,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                        Expanded(child: Container()),
                        SizedBox(
                          height: 20.w,
                          width: 90.w,
                          child: ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: model.limitGroup,
                            itemBuilder: (context, indexs) {
                              List<Participants>? participants =
                                  model.participants ?? [];
                              return _buildUserHead(
                                  indexs < participants.length
                                      ? participants[indexs]
                                      : null,
                                  indexs);
                            },
                          ),
                        ),
                        Visibility(
                            visible: model.status == 1 ? false : true,
                            child: RichText(
                              text: TextSpan(children: [
                                TextSpan(
                                    text: '还差',
                                    style: TextStyle(
                                        fontSize: 14.w,
                                        color: COLOR.hexColor('#666666'),
                                        fontWeight: FontWeight.w500)),
                                TextSpan(
                                    text:
                                        '${model.limitGroup! - model.nowJoin!}人',
                                    style: TextStyle(
                                      fontSize: 16.w,
                                      color: COLOR.hexColor('#F52443'),
                                    )),
                                TextSpan(
                                    text: '成团',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: COLOR.hexColor('#666666'),
                                      fontWeight: FontWeight.w500,
                                    )),
                              ]),
                            )),
                        Visibility(
                            visible: model.status == 1,
                            child: Text(
                              "已成团",
                              style: TextStyle(
                                color: COLOR.hexColor("#F52443"),
                                fontSize: 14.w,
                                fontWeight: FontWeight.w600,
                              ),
                            )),
                      ],
                    ),
                    Padding(padding: EdgeInsets.only(top: 15.w)),
                    Text(
                      "${model.info}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: COLOR.hexColor("#333333"),
                        fontSize: 12.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Expanded(child: Container()),
                    Visibility(
                      visible: model.status == 0,
                      child: Flex(
                        direction: Axis.horizontal,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 102.w,
                                height: 55.w,
                                decoration: BoxDecoration(
                                  color: COLOR.hexColor('#FFE2E6'),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      RichText(
                                        text: TextSpan(children: [
                                          TextSpan(
                                              text: '拼团价',
                                              style: TextStyle(
                                                  fontSize: 11.w,
                                                  color:
                                                      COLOR.hexColor('#FF415D'),
                                                  fontWeight: FontWeight.w500)),
                                          TextSpan(
                                              text: '${model.groupPrice}',
                                              style: TextStyle(
                                                fontSize: 20.w,
                                                color:
                                                    COLOR.hexColor('#FF0026'),
                                              )),
                                        ]),
                                      ),
                                      RichText(
                                        text: TextSpan(children: [
                                          TextSpan(
                                              text: '原价',
                                              style: TextStyle(
                                                  fontSize: 11.w,
                                                  decoration: TextDecoration
                                                      .lineThrough,
                                                  color:
                                                      COLOR.hexColor('#FF415D'),
                                                  fontWeight: FontWeight.w500)),
                                          TextSpan(
                                              text: '${model.price}',
                                              style: TextStyle(
                                                fontSize: 11.w,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                color:
                                                    COLOR.hexColor('#FF415D'),
                                              )),
                                        ]),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(left: 95.w),
                                width: 102.w,
                                height: 55.w,
                                decoration: BoxDecoration(
                                  color: COLOR.hexColor(model.buyGroupNot!
                                      ? '#8776FF'
                                      : '#F52443'),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    memberController.onSubmitGold(model);
                                    setState(() {});
                                  },
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: <Widget>[
                                        Text(
                                          model.buyGroupNot == true
                                              ? '等待拼单'
                                              : '参与拼单',
                                          style: TextStyle(
                                            color: COLOR.hexColor("#ffffff"),
                                            fontSize: 14.w,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: model.status == 1,
                      child: Container(
                        width: 123.w,
                        height: 34.w,
                        decoration: BoxDecoration(
                          color: COLOR.hexColor('#F7F7F7'),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            '已抢光，下次再来吧',
                            style: TextStyle(
                              color: COLOR.hexColor("#AFAFAF"),
                              fontSize: 11.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: 20.w),
          child: SizedBox(
            width: double.infinity,
            height: 6.w,
            child: Container(
              color: COLOR.hexColor("#F0F0F0"),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildUserHead(Participants? participants, int index) {
    double offset = index * -8;
    return Transform.translate(
      offset: Offset(offset, 0), // X轴偏移
      child: Container(
        child: participants == null
            ? Image.asset(
                'assets/mine/img_group_member_normal.png',
                width: 21.w,
                height: 21.w,
              )
            : ImageView(
                src: participants == null ? '' : '${participants.logo}',
                width: 21.w,
                height: 21.w,
                defaultPlace: participants == null
                    ? 'assets/mine/img_group_member_normal.png'
                    : Assets.avatarplaceholer,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(20.w),
              ),
      ),
    );
  }
}
