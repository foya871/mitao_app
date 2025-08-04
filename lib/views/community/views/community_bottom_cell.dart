import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';

class CommunityBottomCell extends StatefulWidget {
  final CommunityModel data;
  final bool showShareButton;
  final bool showPreviewNum;

  const CommunityBottomCell({
    super.key,
    required this.data,
    this.showShareButton = false,
    this.showPreviewNum = true,
  });

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  Future communityPraise(int dynamicId, bool isLike) async {
    final resp = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (resp) {
      setState(() {
        if (isLike == true) {
          widget.data.realLikes = (widget.data.realLikes! - 1);
        } else {
          widget.data.realLikes = (widget.data.realLikes! + 1);
        }
        widget.data.isLike = !isLike;
      });
    }
  }

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final resp = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    if (resp) {
      setState(() {
        if (isFavorite == true) {
          widget.data.realFavorites = (widget.data.realFavorites! - 1);
        } else {
          widget.data.realFavorites = (widget.data.realFavorites! + 1);
        }
        widget.data.isFavorite = !isFavorite;
      });
    }
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: widget.showPreviewNum
          ? MainAxisAlignment.center
          : MainAxisAlignment.spaceBetween,
      spacing: widget.showPreviewNum ? 20.w : 0,
      children: <Widget>[
        Row(
          children: <Widget>[
            Image.asset(
              widget.data.isLike == true
                  ? 'assets/community/icon_community_praise_selected.png'
                  : 'assets/community/icon_community_praise_unselected.png',
              width: 15.w,
              height: 15.w,
            ),
            SizedBox(width: 5.w),
            Text(
              '${widget.data.realLikes ?? 0}',
              style: TextStyle(
                  color: COLOR.hexColor('#999999'),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400),
            )
          ],
        ).onOpaqueTap(() {
          communityPraise(widget.data.dynamicId ?? 0, widget.data.isLike!);
        }),
        Row(
          children: <Widget>[
            Image.asset(
              widget.data.isFavorite == true
                  ? 'assets/community/icon_community_collect_selected.png'
                  : 'assets/community/icon_community_collect_unselected.png',
              width: 15.w,
              height: 14.w,
            ),
            SizedBox(width: 5.w),
            Text(
              '${widget.data.realFavorites ?? 0}',
              style: TextStyle(
                  color: COLOR.hexColor('#999999'),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400),
            )
          ],
        ).onOpaqueTap(() {
          communityFavorite(
              widget.data.dynamicId ?? 0, widget.data.isFavorite!);
        }),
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
        if (widget.showShareButton)
          Row(
            children: <Widget>[
              Image.asset(
                'assets/community/icon_community_share.png',
                width: 14.w,
                height: 14.w,
              ),
              8.w.horizontalSpace,
              Text(
                '0',
                style: TextStyle(
                    color: COLOR.color_999999,
                    fontSize: 12.w,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ).paddingLeft(20.w)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.showPreviewNum) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          TextView(
            text: '浏览量${Utils.numFmtCh(widget.data.fakeWatchTimes ?? 0)}',
            color: COLOR.hexColor('#999999'),
            fontSize: 12.w,
          ),
          _buildActionButtons(),
        ],
      );
    } else {
      return _buildActionButtons();
    }
  }
}
