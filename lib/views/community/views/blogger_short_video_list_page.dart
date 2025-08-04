import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/views/short_video_player/short_video_list/short_video_list_cell.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/controllers/blogger_video_list_page_controller.dart';

class BloggerShortVideoListPage extends StatefulWidget {
  final int userId;

  const BloggerShortVideoListPage({super.key, required this.userId});

  @override
  State createState() => _BloggerShortVideoListPageState();
}

class _BloggerShortVideoListPageState extends State<BloggerShortVideoListPage> {
  @override
  void initState() {
    Get.lazyPut(
        () => BloggerVideoListPageController(
              dataType: 2,
              userId: widget.userId,
            ),
        tag: '2');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BloggerVideoListPageController>(tag: '2');
    return BaseRefreshWidget(
      controller,
      child: GetBuilder<BloggerVideoListPageController>(
        id: 2,
        tag: '2',
        builder: (_) {
          return MasonryGridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 8.w,
            crossAxisSpacing: 4.w,
            itemCount: _.videoList.length,
            itemBuilder: (context, index) {
              final v = _.videoList[index];
              final h = v.height! == 0 ? 273.w : v.height! / v.width! * 173.w;
              return ShortVideoListCell(
                width: 183.w,
                imageHeight: h,
                model: v,
              ).onOpaqueTap(() {
                Get.toShortVideoPlay(_.videoList, initVideoId: v.videoId);
              });
            },
          ).marginOnly(left: 14.w, right: 14.w, top: 9.w);
        },
      ),
    );
  }
}
