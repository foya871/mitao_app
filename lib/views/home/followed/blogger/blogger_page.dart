import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/easy_button.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/components/no_more/no_more.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/generate/app_image_path.dart';
import 'package:mitao_app/model/blogger/blogger_models.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/home/followed/blogger/blogger_controller.dart';

class BloggerPage extends GetView<BloggerController> {
  const BloggerPage({super.key});

  Widget _buildTabBar() {
    final tabs = controller.tabs.map((e) => Tab(text: e.item1)).toList();
    final indicatorColor = Styles.color.primary;
    final fontSize = Styles.fontSize.lm;
    final unselectedColor = Styles.color.primaryText;
    final selectedStyle = TextStyle(
      color: indicatorColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return TabBar(
      controller: controller.tabController,
      tabAlignment: TabAlignment.start,
      tabs: tabs,
      labelStyle: selectedStyle,
      unselectedLabelStyle: unselectedStyle,
      isScrollable: true,
      dividerHeight: 0,
      indicator: EasyFixedIndicator(
        color: indicatorColor,
        width: 10.w,
        height: 3.w,
      ),
      indicatorPadding: EdgeInsets.only(bottom: 6.w),
      labelColor: indicatorColor,
      indicatorWeight: 1,
    );
  }

  Widget _buildUserLogo(BloggerModel blogger) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        ImageView(
          src: blogger.logo,
          width: 35.w,
          height: 35.w,
          borderRadius: BorderRadius.circular(35.w / 2),
        ),
        if (blogger.age != 0 && blogger.gender != 3)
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
                    src: blogger.gender == 1
                        ? AppImagePath.community_community_women
                        : AppImagePath.community_community_man,
                    width: 4.w,
                    height: 5.w,
                  ),
                  TextView(
                    text: "${blogger.age}",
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

  _buildBloggerItem(BloggerModel blogger) {
    return Row(
      children: [
        _buildUserLogo(blogger),
        10.w.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(
              text: blogger.nickName,
              color: COLOR.color_333333,
              fontSize: 16.w,
            ),
            TextView(
              text: "${blogger.bu}粉丝·${blogger.workNum}作品",
              color: COLOR.color_666666,
              fontSize: 10.w,
            )
          ],
        ),
        const Spacer(),
        EasyButton(
          blogger.isAttention
              ? "已关注"
              : (controller.tabController.index == 0 ? "+关注" : "求关注"),
          width: 60.w,
          height: 23.w,
          backgroundColor:
              blogger.isAttention ? Colors.white : COLOR.color_F52443,
          textStyle: TextStyle(
            color: blogger.isAttention ? COLOR.color_F52443 : Colors.white,
            fontSize: 12.w,
          ),
          borderRadius: BorderRadius.circular(23.w),
          borderColor: blogger.isAttention ? COLOR.color_F52443 : Colors.white,
          borderWidth: 1.w,
          onTap: () async {
            await controller.attentionUser(blogger);
          },
        )
      ],
    )
        .paddingOnly(left: 14.w, right: 24.w)
        .onTap(() => Get.toBloggerDetail(userId: blogger.userId));
  }

  Widget _buildContentView({required bool type}) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () {
        controller.fetchBloggerList(isRefresh: true, type: type);
      },
      onLoad: () {
        controller.fetchBloggerList(isRefresh: false, type: type);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingControllers[type]!,
        padding: EdgeInsets.symmetric(vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<BloggerModel>(
          firstPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (_) => const NoMore(),
          noItemsFoundIndicatorBuilder: (_) => const NoData(),
          itemBuilder: (_, value, __) {
            return _buildBloggerItem(value);
          },
        ),
        separatorBuilder: (_, __) => 8.verticalSpace,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _buildTabBar(),
        bottom: PreferredSize(
            preferredSize: Size.zero,
            child: Divider(
              color: COLOR.color_F0F0F0,
            )),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: controller.tabs
            .map((e) => _buildContentView(type: e.item2).keepAlive)
            .toList(),
      ),
    );
  }
}
