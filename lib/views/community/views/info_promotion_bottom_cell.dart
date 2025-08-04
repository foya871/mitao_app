import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/info_promotion_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';

class InfoPromotionBottomCell extends StatefulWidget {
  final InfoPromotionModel data;

  const InfoPromotionBottomCell({super.key, required this.data});

  @override
  State createState() => _InfoPromotionBottomCellState();
}

class _InfoPromotionBottomCellState extends State<InfoPromotionBottomCell> {
  Future infoPromotionPraise(int infoId, bool like) async {
    final resp = await Api.infoPromotionPraise(
      infoId: infoId,
      like: like,
    );
    if (resp) {
      setState(() {
        if (like == true) {
          widget.data.fakeLikes = (widget.data.fakeLikes! - 1);
        } else {
          widget.data.fakeLikes = (widget.data.fakeLikes! + 1);
        }
        widget.data.like = !like;
      });
    }
  }

  Future infoPromotionFavorite(int infoId, bool favorite) async {
    final resp = await Api.infoPromotionFavorite(
      infoId: infoId,
      favorite: favorite,
    );
    if (resp) {
      setState(() {
        if (favorite == true) {
          widget.data.fakeFavorites = (widget.data.fakeFavorites! - 1);
        } else {
          widget.data.fakeFavorites = (widget.data.fakeFavorites! + 1);
        }
        widget.data.favorite = !favorite;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        TextView(
          text: '浏览量${Utils.numFmtCh(widget.data.fakeWatchTimes ?? 0)}',
          color: COLOR.hexColor('#999999'),
          fontSize: 12.w,
        ),
        Row(
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(
                  widget.data.like == true
                      ? 'assets/community/icon_community_praise_selected.png'
                      : 'assets/community/icon_community_praise_unselected.png',
                  width: 15.w,
                  height: 15.w,
                ),
                SizedBox(width: 5.w),
                Text(
                  '${widget.data.fakeLikes ?? 0}',
                  style: TextStyle(
                      color: COLOR.hexColor('#999999'),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400),
                )
              ],
            ).onOpaqueTap(() {
              infoPromotionPraise(widget.data.infoId ?? 0, widget.data.like!);
            }),
            SizedBox(width: 20.w),
            Row(
              children: <Widget>[
                Image.asset(
                  widget.data.favorite == true
                      ? 'assets/community/icon_community_collect_selected.png'
                      : 'assets/community/icon_community_collect_unselected.png',
                  width: 15.w,
                  height: 14.w,
                ),
                SizedBox(width: 5.w),
                Text(
                  '${widget.data.fakeFavorites ?? 0}',
                  style: TextStyle(
                      color: COLOR.hexColor('#999999'),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400),
                )
              ],
            ).onOpaqueTap(() {
              infoPromotionFavorite(
                  widget.data.infoId ?? 0, widget.data.favorite!);
            }),
            SizedBox(width: 20.w),
            Row(
              children: <Widget>[
                Image.asset(
                  'assets/community/icon_community_comment.png',
                  width: 14.w,
                  height: 14.w,
                ),
                SizedBox(width: 5.w),
                Text(
                  '${widget.data.commentNum ?? 0}',
                  style: TextStyle(
                      color: COLOR.hexColor('#999999'),
                      fontSize: 12.w,
                      fontWeight: FontWeight.w400),
                )
              ],
            ),
          ],
        ),
      ],
    );
  }
}
