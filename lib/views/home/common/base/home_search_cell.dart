import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/generate/app_image_path.dart';

import '../../../../assets/assets.dart';
import '../../../../components/short_widget/search_entry_cell.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/extension.dart';

class HomeSearchCell extends StatelessWidget {
  final EdgeInsets? margin;
  const HomeSearchCell({super.key, this.margin});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 16.w,
      children: [
        const Expanded(
          child: SearchEntryCell(
            searchType: 1,
          ),
        ),
        Image.asset(AppImagePath.images_icons_video_box_entry, width: 38.w, height: 38.w)
            .onTap(() {
          Get.toNamed(Routes.filmLibrary);
        }),
        Image.asset(AppImagePath.icon_ic_welfare, width: 38.w, height: 38.w)
            .onTap(() {
          Get.toNamed(Routes.welfare);
        }),
      ],
    );
  }
}
