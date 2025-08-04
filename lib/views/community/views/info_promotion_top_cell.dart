import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/info_promotion_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';

class InfoPromotionTopCell extends StatefulWidget {
  final InfoPromotionModel data;
  final bool showTime;

  const InfoPromotionTopCell(
      {super.key, required this.data, required this.showTime});

  @override
  State createState() => _InfoPromotionTopCellState();
}

class _InfoPromotionTopCellState extends State<InfoPromotionTopCell> {
  Future infoPromotionAttention(int toUserId, bool attention) async {
    final resp = await Api.infoPromotionAttention(
      toUserId: toUserId,
      attention: attention,
    );
    if (resp) {
      setState(() {
        widget.data.attention = !attention;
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
            ClipOval(
              child: ImageView(
                src: widget.data.logo ?? '',
                width: 35.w,
                height: 35.w,
              ),
            ).onOpaqueTap(() {
              Get.toBloggerDetail(userId: widget.data.userId ?? 0);
            }),
            SizedBox(width: 7.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: widget.data.nickName ?? '',
                  color: COLOR.hexColor('#333333'),
                  fontSize: 16.w,
                ),
                Visibility(
                  maintainSize: false,
                  maintainAnimation: true,
                  maintainState: true,
                  maintainInteractivity: false,
                  visible: widget.showTime,
                  child: Row(
                    children: [
                      TextView(
                        text: Utils.dateFmt(widget.data.checkAt ?? '',
                            const ['yyyy', '年', 'mm', '月', 'dd', '日']),
                        color: COLOR.hexColor('#8D9198'),
                        fontSize: 11.w,
                      ),
                      SizedBox(width: 10.w),
                      TextView(
                        text:
                            '浏览量${Utils.numFmtCh(widget.data.fakeWatchTimes ?? 0)}',
                        color: COLOR.hexColor('#8D9198'),
                        fontSize: 11.w,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        Image.asset(
          widget.data.attention == true
              ? 'assets/community/icon_community_attention.png'
              : 'assets/community/icon_community_attention_no.png',
          width: 46.w,
          height: 22.w,
        ).onOpaqueTap(() {
          infoPromotionAttention(
              widget.data.userId ?? 0, widget.data.attention!);
        }),
      ],
    );
  }
}
