import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/circle_image.dart';
import 'package:mitao_app/model/comment/comment_model.dart';
import 'package:mitao_app/utils/ad_jump.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:mitao_app/views/player/views/comment_sub_cell.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';
import '../../../http/service/api_service.dart';
import 'comment_list.dart';

class CommentCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel, CommentModel) tapList;
  final void Function(CommentModel) likeLelvel1;
  final void Function(CommentModel, CommentModel) likeLevel2;
  final CommentsType type;
  final int? videoId;
  final int? esplodId;
  final int? dynamicId;
  final int? infoId;
  final int? playlistId;
  const CommentCell(
      {super.key,
      required this.model,
      this.videoId,
      this.dynamicId,
      this.infoId,
      this.esplodId,
      this.playlistId,
      required this.type,
      required this.tap,
      required this.tapList,
      required this.likeLelvel1,
      required this.likeLevel2});

  @override
  State<StatefulWidget> createState() {
    return CommentCellState();
  }
}

class CommentCellState extends State<CommentCell> {
  //头像
  _buildLogo() {
    return CircleImage.network(
      widget.model.logo,
      size: 34.w,
    );
  }

  addURL(CommentsType type) {
    if (type == CommentTypeEnumValue.esploid) {
      return "episode/commentList";
    }
    if (type == CommentTypeEnumValue.circle) {
      return "community/dynamic/commentList";
    }
    if (type == CommentTypeEnumValue.infoPromotion) {
      return "infoPromotion/commentList";
    }
    if (type == CommentTypeEnumValue.playList) {
      return "playlist/commentList";
    }
    return "video/commentList";
  }

  /// 获取二级回复
  Future getSecondCommentList() async {
    try {
      final params = widget.type == CommentTypeEnumValue.esploid
          ? {"episodeId": widget.esplodId}
          : widget.type == CommentTypeEnumValue.circle
              ? {"dynamicId": widget.dynamicId}
              : widget.type == CommentTypeEnumValue.infoPromotion
                  ? {"infoId": widget.infoId}
                  : widget.type == CommentTypeEnumValue.playList
                      ? {"playlistId": widget.playlistId}
                      : {"videoId": widget.videoId};
      final s = await httpInstance.get(
        url: addURL(widget.type),
        queryMap: {
          ...params,
          "page": 1,
          "pageSize": 100,
          "parentId": widget.model.commentId,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return;
      }
      widget.model.replyItems = s;
      if (mounted) {
        setState(() {});
      }
    } catch (_) {}
  }

//名字和时间
  _buildNameAndTime() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: widget.model.nickName,
            style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w),
          ),
          WidgetSpan(
              child: SizedBox(
            width: 2.w,
          )),
          TextSpan(
              text: Utils.dateFmt(widget.model.createdAt, ['mm', '-', 'dd']),
              style: kTextStyle(COLOR.hexColor("#999"), fontsize: 11.w)),
        ],
      ),
    ).paddingBottom(4.w);
  }

  ///内容
  _buildContent() {
    return Text(
      widget.model.content,
      style: kTextStyle(
          COLOR.hexColor(widget.model.officialComment ? "#F52443" : "#333"),
          fontsize: 12.w),
    ).paddingBottom(12.w).onOpaqueTap(() {
      if (widget.model.officialComment) {
        kAdjump(widget.model.jumpUrl, {});
      }
    });
  }

  ///点赞和回复
  _buildLikeAndReply() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          widget.model.isLike
              ? 'assets/player/like_y.png'
              : 'assets/player/like.png',
          width: 18.w,
          height: 18.w,
        ).onOpaqueTap(() {
          widget.likeLelvel1(widget.model);
        }),
        SizedBox(width: 8.w),
        Text(Utils.numFmt(widget.model.fakeLikes),
            style: kTextStyle(COLOR.hexColor("#BEBEBE"), fontsize: 12.w)),
        Text('回复', style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w))
            .marginOnly(left: 20.w)
            .onOpaqueTap(() {
          widget.tap(widget.model);
        }),
      ],
    );
  }

  _buildExpand() {
    return widget.model.replyNum == 0
        ? const SizedBox()
        : (widget.model.replyItems?.isEmpty ?? true)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(AppImagePath.player_zk, width: 13.w, height: 7.w),
                  Text("查看${widget.model.replyNum}条回复",
                          style: kTextStyle(COLOR.hexColor("#F5008C"),
                              fontsize: 12.w))
                      .marginLeft(15.w),
                ],
              ).marginOnly(top: 14.w).onOpaqueTap(() {
                getSecondCommentList();
              })
            : Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.model.replyItems!
                    .map((e) => CommentSubCell(
                          model: e,
                          tap: (subItem) {
                            widget.tapList(widget.model, subItem);
                          },
                          likeTap: (e) {
                            widget.likeLevel2(widget.model, e);
                          },
                        ))
                    .toList(),
              ).marginTop(14.w);
  }

  _buildRight() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildNameAndTime(),
          _buildContent(),
          widget.model.officialComment
              ? const SizedBox.shrink()
              : _buildLikeAndReply(),
          _buildExpand(),
        ],
      ).paddingOnly(left: 8.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLogo(),
        _buildRight(),
      ],
    ).onOpaqueTap(() {
      widget.tap(widget.model);
    }).paddingBottom(15.w);
  }
}
