import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../model/station_model.dart';
import '../../../utils/ad_utils.dart';
import '../../../utils/enum.dart';
import '../../ad_banner/insert_ad.dart';
import 'station_base_cell.dart';

class StationOrInsertAdCell extends StatelessWidget {
  final StationOrAdPlaceHolderModel model;
  final EdgeInsets? padding;
  final bool? bodyNoPadding;
  final ClassifyMark classifyMark;
  const StationOrInsertAdCell({
    super.key,
    required this.model,
    this.padding,
    this.bodyNoPadding,
    required this.classifyMark,
  });

  @override
  Widget build(BuildContext context) {
    if (model is StationModel) {
      return StationBaseCell(
        station: model,
        padding: padding,
        bodyNoPadding: bodyNoPadding,
        classifyMark: classifyMark,
      );
    } else if (model is InsertAdPlaceHolderModel) {
      return Container(
        padding: padding ?? EdgeInsets.zero,
        child: InsertAd.fromPlaceholder(model, height: 74.w),
      );
    } else {
      assert(false, 'StationOrInsertAdCell bad mode $model');
      return const SizedBox.shrink();
    }
  }
}
