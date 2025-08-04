import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/short_widget/video_base_cell.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/controllers/blogger_video_list_page_controller.dart';

class BloggerVideoListPage extends StatefulWidget {
  final int userId;

  const BloggerVideoListPage({super.key, required this.userId});

  @override
  State createState() => _BloggerVideoListPageState();
}

class _BloggerVideoListPageState extends State<BloggerVideoListPage> {
  @override
  void initState() {
    Get.lazyPut(
        () => BloggerVideoListPageController(
              dataType: 1,
              userId: widget.userId,
            ),
        tag: '1');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BloggerVideoListPageController>(tag: '1');
    return BaseRefreshWidget(
      controller,
      child: GetBuilder<BloggerVideoListPageController>(
        id: 1,
        tag: '1',
        builder: (_) {
          return MasonryGridView.builder(
            gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            mainAxisSpacing: 8.w,
            crossAxisSpacing: 4.w,
            itemCount: _.videoList.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final video = _.videoList[index];
              return VideoBaseCell.small(
                video: video,
              ).onOpaqueTap(() {
                Get.toShortVideoPlay(_.videoList, initVideoId: video.videoId);
              });
            },
          ).marginOnly(left: 14.w, right: 14.w);
        },
      ),
    );
  }
}
