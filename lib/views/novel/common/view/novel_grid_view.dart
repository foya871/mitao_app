import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/model/novel/novel_model.dart';
import 'package:mitao_app/routes/routes.dart';

import 'novel_item_view.dart';

class NovelGridView extends StatelessWidget {
  final List<NovelModel> list; // 通过构造函数接收列表
  final bool shrinkWrap;
  final ScrollPhysics? physics;

  const NovelGridView(this.list,
      {this.shrinkWrap = false, this.physics, Key? key})
      : super(key: key); // 构造函数
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: shrinkWrap,
      physics: physics,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 119.w / 187.h,
        mainAxisSpacing: 14.h,
        crossAxisSpacing: 8.w,
      ),
      itemCount: list.length,
      itemBuilder: (BuildContext context, int index) {
        NovelModel model = list[index];
        return GestureDetector(
          onTap: () {
            Get.toNamed(
              Routes.novel_details,
              arguments: {
                "fictionId": model.fictionId,
              },
              preventDuplicates: false,
            );
          },
          child: NovelItemView(
            novelName: model.fictionTitle,
            coverImage: model.coverImg,
          ),
        ); // Replace with your data
      },
    );
  }
}
