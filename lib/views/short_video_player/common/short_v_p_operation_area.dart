import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/circle_image.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/safe_state.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../model/play/cdn_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../../../../utils/utils.dart';
import '../../../model/play/video_detail_model.dart';
import 'popup/short_comment_bottom_sheet.dart';
import 'popup/short_select_cdn_line_dialog.dart';
import 'short_v_p_cell_controller.dart';

///
/// 右边操作 右侧广告, 关注, 收藏，评论，分享, 选线
///
class ShortVPOperationArea extends StatefulWidget {
  final VideoDetail detail;
  final List<CdnRsp> cdnLines;
  final CdnRsp? currentCdn;
  final ValueCallback<CdnRsp>? onTapLine;
  final ShortVPCellController controller;
  final VoidCallback? onTapClearMode;

  const ShortVPOperationArea(
    this.detail, {
    super.key,
    required this.controller,
    required this.cdnLines,
    this.currentCdn,
    this.onTapLine,
    this.onTapClearMode,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPOperationArea> {
  VideoDetail get detail => widget.detail;

  Future<void> _onTapAttention() async {
    ///只允许关注 不允许取消关注
    final attention = detail.attention ?? false;
    if (attention) return;
    final ok = await Api.toogleAttentionUser(
      detail.userId!,
      attention: attention,
    );
    if (!ok) return;
    setState(() {
      detail.attention = !attention;
    });
  }

  // Future<void> _onTapLike() async {
  //   final like = base.like ?? false;
  //   final ok = await Api.toggleLikeVideo(
  //     videoId: base.videoId!,
  //     liked: like,
  //   );
  //   if (!ok) return;
  //   setState(() {
  //     base.onToggleLikeSuccess();
  //   });
  // }

  Future<void> _onTapFav() async {
    final favorite = detail.favorite ?? false;
    final ok = await Api.toggleFavVideo(
      videoId: detail.videoId!,
      faved: favorite,
    );
    if (!ok) return;
    setState(() {
      detail.onToggleFavSuccess();
    });
  }

  Widget _buildBtn({
    required String name,
    required String icon,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        EasyButton.child(
          Image.asset(
            icon,
            fit: BoxFit.fitWidth,
          ),
          width: 30.w,
          height: 30.w,
          loadingSize: 10.w,
          onTap: onTap,
        ),
        if (name.isNotEmpty) ...[
          SizedBox(height: 2.w),
          Text(
            name,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 12.w),
          )
        ]
      ],
    );
  }

  Widget _buildLogo() => Stack(
        clipBehavior: Clip.none,
        children: [
          CircleImage.network(
            detail.logo,
            size: 50.w,
            borderSize: 1.w,
            borderColor: COLOR.white,
            onTap: () => Get.toBloggerDetail(userId: detail.userId!),
          ),
          if (detail.attention != true)
            Positioned(
              bottom: -5.w,
              child: EasyButton.child(
                Image.asset(AppImagePath.short_focus_y),
                width: 50.w,
                height: 15.w,
                loadingSize: 5.w,
                onTap: _onTapAttention,
              ).bottomCenter,
            ),
        ],
      );

  Widget _buildFav() => _buildBtn(
        name: detail.fakeFavorites == 0
            ? '收藏'
            : Utils.numFmt(detail.fakeFavorites!, upper: true),
        icon: detail.favorite == true
            ? AppImagePath.short_like_y
            : AppImagePath.short_like,
        onTap: _onTapFav,
      );

  // Widget _buildLike() => _buildBtn(
  //       name: base.fakeLikes == 0
  //           ? '点赞'
  //           : Utils.numFmt(base.fakeLikes!, upper: true),
  //       icon: base.like == true
  //           ? AppImagePath.short_like_y
  //           : AppImagePath.short_like,
  //       onTap: _onTapLike,
  //     );

  Widget _buildComment() => _buildBtn(
        name: detail.commentNum == 0
            ? '评论'
            : Utils.numFmt(detail.commentNum!, upper: true),
        icon: AppImagePath.short_comment,
        onTap: ShortCommentBottomSheet(
          detail.videoId!,
          commentCount: detail.commentNum ?? 0,
        ).show,
      );

  Widget _buildShare() => _buildBtn(
        name: '分享',
        icon: AppImagePath.short_share,
        onTap: () => Get.toNamed(Routes.share),
      );

  Widget _buildChooseLine() => _buildBtn(
        name: '',
        icon: AppImagePath.short_line,
        onTap: () => ShortSelectCdnLineDialog(
          cdnLines: widget.cdnLines,
          currentCdn: widget.currentCdn,
          onTapLine: widget.onTapLine,
        ).show(),
      );

  Widget _buildClearScreen() => _buildBtn(
        name: '',
        icon: AppImagePath.short_eye_close,
        onTap: () => widget.onTapClearMode?.call(),
      );

  @override
  Widget build(BuildContext context) {
    final noneClearMode = !widget.controller.clearMode.value;
    return Column(
      spacing: 15.w,
      children: [
        if (noneClearMode) _buildLogo(),
        if (noneClearMode) _buildFav(),
        if (noneClearMode) _buildComment(),
        if (noneClearMode) _buildShare(),
        if (noneClearMode) _buildChooseLine(),
        _buildClearScreen(),
      ],
    );
  }
}
