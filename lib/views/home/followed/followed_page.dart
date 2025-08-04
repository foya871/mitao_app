import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:mitao_app/model/blogger/blogger_models.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/community_cell.dart';
import 'package:mitao_app/views/home/followed/followed_controller.dart';

class FollowedPage extends GetView<FollowedController> {
  const FollowedPage({super.key});

  _buildBlogger(BloggerModel blogger) {
    return Container(
      width: 96.w,
      height: 124.w,
      decoration: BoxDecoration(
        color: COLOR.color_EFEFEF,
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            src: blogger.logo,
            width: 57.w,
            height: 57.w,
            borderRadius: BorderRadius.circular(57.w),
          ),
          8.verticalSpace,
          TextView(
            text: blogger.nickName,
            color: Colors.black,
            fontSize: 12.w,
          ),
          3.verticalSpace,
          TextView(
            text: "${blogger.bu}粉丝·${blogger.workNum}作品",
            color: COLOR.color_666666,
            fontSize: 10.w,
          )
        ],
      ),
    ).onTap(() => Get.toBloggerDetail(userId: blogger.userId));
  }

  Widget _buildHotBlgger() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextView(
              text: "热门博主",
              color: COLOR.color_333333,
              fontSize: 18.w,
              fontWeight: FontWeight.w500,
            ),
            Row(
              children: [
                TextView(
                  text: "更多博主",
                  color: COLOR.color_999999,
                  fontSize: 11.w,
                ),
                4.horizontalSpace,
                ImageView(
                  src: AppImagePath.icon_grey_arrow,
                  width: 7.w,
                  height: 12.w,
                )
              ],
            ).onOpaqueTap(() {
              Get.toNamed(Routes.blogger);
            })
          ],
        ),
        12.verticalSpace,
        SizedBox(
          height: 124.w,
          child: Obx(
            () => ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.bloggers.length,
              itemBuilder: (context, index) {
                return _buildBlogger(controller.bloggers[index]);
              },
              separatorBuilder: (BuildContext context, int index) {
                return 8.horizontalSpace;
              },
            ),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      onRefresh: () => controller.onRefresh(),
      onLoad: () => controller.fetchAttentionCommunityList(isRefresh: false),
      child: CustomScrollView(
        slivers: [
          const AdBanner.index().baseMarginHorizontal.sliver,
          18.verticalSpace.sliver,
          _buildHotBlgger().baseMarginHorizontal.sliver,
          20.verticalSpace.sliver,
          Obx(
            () => SliverList.separated(
              itemCount: controller.attentionCommunityList.length,
              itemBuilder: (context, index) {
                return CommunityCell(
                    data: controller.attentionCommunityList[index],
                    isAttentionType: true,
                    hideTopView: false);
              },
              separatorBuilder: (context, index) {
                return Divider(
                  color: COLOR.color_F0F0F0.withValues(alpha: 0.7),
                  height: 2.w,
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
