import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/utils/enum.dart';

import '../../../../assets/styles.dart';
import '../../../../components/divider/default_divider.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/popup/dialog/abstract_dialog.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/play/cdn_model.dart';
import '../../../../utils/color.dart';

class ShortSelectCdnLineDialog extends AbstractDialog {
  final List<CdnRsp> cdnLines;
  final CdnRsp? currentCdn;
  final ValueCallback<CdnRsp>? onTapLine;
  ShortSelectCdnLineDialog({
    required this.cdnLines,
    this.currentCdn,
    this.onTapLine,
  }) : super(borderRadius: Styles.borderRadius.all(12.w));
  @override
  Widget build() => _Widget(
        cdnLines: cdnLines,
        currentCdn: currentCdn,
        onTapLine: onTapLine,
      );
}

class _Widget extends StatelessWidget {
  final List<CdnRsp> cdnLines;
  final CdnRsp? currentCdn;
  final ValueCallback<CdnRsp>? onTapLine;

  const _Widget({required this.cdnLines, this.currentCdn, this.onTapLine});

  Widget _buildTitle() => Text(
        '选择线路',
        style: kTextStyle(
          COLOR.color_333333,
          fontsize: 16.w,
          weight: FontWeight.bold,
        ),
      );

  Widget _buildOne(CdnRsp cdn, bool isSelected) => EasyButton(
        cdn.line ?? '',
        textStyle: kTextStyle(
          isSelected ? COLOR.white : COLOR.color_333333,
          fontsize: 12.w,
        ),
        backgroundImage: isSelected
            ? const DecorationImage(
                image: AssetImage(AppImagePath.short_line_bg),
                fit: BoxFit.cover)
            : null,
        backgroundColor: isSelected ? null : COLOR.color_E5E5E5,
        width: 112.w,
        height: 30.w,
        borderRadius: BorderRadius.circular(6.w),
        onTap: () {
          onTapLine?.call(cdn);
          Get.back();
        },
      );

  Widget _buildCdnList() => Column(
        spacing: 10.w,
        children: cdnLines
            .slices(2)
            .map(
              (r) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                    r.map((e) => _buildOne(e, e.id == currentCdn?.id)).toList(),
              ),
            )
            .toList(),
      );

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 15.w),
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.all(12.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(),
            DefaultDivider(marginTop: 15.w, marginBottom: 10.w),
            _buildCdnList(),
            10.verticalSpaceFromWidth,
          ],
        ),
      );
}
