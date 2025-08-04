import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:mitao_app/views/community/views/community_vip_view.dart';

class CommunityTopCell extends StatefulWidget {
  final CommunityModel data;
  final bool showTime;
  final bool showGender;

  const CommunityTopCell({
    super.key,
    required this.data,
    required this.showTime,
    this.showGender = false,
  });

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.data.isAttention = !isAttention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            _buildUserLogo(),
            SizedBox(width: 7.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    TextView(
                      text: widget.data.nickName ?? '',
                      color: COLOR.hexColor('#333333'),
                      fontSize: 16.w,
                    ),
                    CommunityVipView(
                      vipType: widget.data.vipType ?? 0,
                    ),
                  ],
                ),
                Visibility(
                  maintainSize: false,
                  maintainAnimation: true,
                  maintainState: true,
                  maintainInteractivity: false,
                  visible: widget.showTime,
                  child: TextView(
                    text: Utils.dateAgo(widget.data.checkAt ?? ''),
                    color: COLOR.hexColor('#8D9198'),
                    fontSize: 11.w,
                  ),
                ),
              ],
            )
          ],
        ),
        Image.asset(
          widget.data.isAttention == true
              ? 'assets/community/icon_community_attention.png'
              : 'assets/community/icon_community_attention_no.png',
          width: 46.w,
          height: 22.w,
        ).onOpaqueTap(() {
          communityAttention(widget.data.userId ?? 0, widget.data.isAttention!);
        }),
      ],
    );
  }

  Widget _buildUserLogo() {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        ImageView(
          src: widget.data.logo ?? "",
          width: 35.w,
          height: 35.w,
          defaultPlace: AppImagePath.icon_avatar,
          borderRadius: BorderRadius.circular(35.w / 2),
        ).onOpaqueTap(() {
          Get.toBloggerDetail(userId: widget.data.userId ?? 0);
        }),
        if (widget.showGender &&
            widget.data.age != 0 &&
            widget.data.gender != null &&
            widget.data.gender != 3)
          Stack(
            alignment: Alignment.center,
            children: [
              ImageView(
                src: AppImagePath.community_community_user_women_back,
                width: 20.w,
                height: 10.w,
              ),
              Row(
                children: [
                  ImageView(
                    src: widget.data.gender == 1
                        ? AppImagePath.community_community_women
                        : AppImagePath.community_community_man,
                    width: 4.w,
                    height: 5.w,
                  ),
                  TextView(
                    text: "${widget.data.age ?? 0}",
                    color: Colors.white,
                    fontSize: 8.w,
                  )
                ],
              )
            ],
          )
      ],
    );
  }
}
