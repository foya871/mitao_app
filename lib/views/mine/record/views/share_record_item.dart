import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/model/mine/share_record_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShareRecordItem extends StatelessWidget {
  final ShareRecordModel data;

  const ShareRecordItem({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Flex(
          direction: Axis.horizontal,
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 48.w,
                    height: 48.w,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ImageView(
                      src: '${data.logo}',
                      width: double.maxFinite,
                      height: double.maxFinite,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    '${data.nickName}',
                    style: TextStyle(
                      color: COLOR.hexColor("#fff"),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Text(Utils.dateFmt(data.createdAt!, ["yyyy", "-", "mm", "-", "dd"]),
                style: TextStyle(
                  color: COLOR.hexColor("#a1a2a7"),
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                )),
          ],
        ),
      ],
    );
  }
}
