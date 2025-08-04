import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data.dart';

import '../../../../assets/styles.dart';
import '../../../../model/mine/group_members_model.dart';
import '../../../../utils/color.dart';
import 'controller/group_members_success_controller.dart';

class GroupBuyMembersSuccessPage extends StatelessWidget {
  const GroupBuyMembersSuccessPage({super.key});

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
        title: Text("拼团记录",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor('#333333'),
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            )),
        centerTitle: true,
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
  final memberController = Get.find<GroupMembersSuccessController>();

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
                  child: ImageView(src: model.coverImg ?? ''),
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
                          height: 21.w,
                          width: 90.w,
                          // width: double.infinity,
                          child: ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: model.participants?.length,
                            itemBuilder: (context, indexs) {
                              List<Participants>? participants =
                                  model.participants ?? [];
                              return participants.isEmpty
                                  ? const SizedBox.shrink()
                                  : _buildUserHead(
                                      participants[indexs], indexs);
                            },
                          ),
                        ),
                        Text(
                          "已成团",
                          style: TextStyle(
                            color: COLOR.hexColor("#F52443"),
                            fontSize: 12.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Padding(padding: EdgeInsets.only(top: 15.w)),
                    Text(
                      "${model.info}",
                      style: TextStyle(
                        color: COLOR.hexColor("#333333"),
                        fontSize: 12.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Expanded(child: Container()),
                    Container(
                      width: 123.w,
                      height: 34.w,
                      decoration: BoxDecoration(
                        color: COLOR.hexColor('#FFE2E6'),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "已成功拼团",
                          style: TextStyle(
                            color: COLOR.hexColor("#FF415D"),
                            fontSize: 12.w,
                            fontWeight: FontWeight.w600,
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
      child: ImageView(
        src: '${participants?.logo}',
        width: 21.w,
        height: 21.w,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.circular(20.w),
        defaultPlace: Assets.avatarplaceholer,
      ),
    );
  }
}
