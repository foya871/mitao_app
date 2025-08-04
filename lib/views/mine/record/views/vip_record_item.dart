import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/model/mine/record_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/utils.dart';

class VipRecordItem extends StatelessWidget {
  final RecordModel data;

  const VipRecordItem({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    var amountStr = data.mark == 1 ? '+${data.amount}' : '-${data.amount}';
    return Container(
        padding: EdgeInsets.only(left: 12.w, right: 12.w),
        width: double.maxFinite,
        height: 79.w,
        decoration: BoxDecoration(
          color: COLOR.hexColor('#F5F5F5'),
          borderRadius: BorderRadius.circular(6.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title!,
                    style: TextStyle(
                      color: COLOR.hexColor("#333333"),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    )),
                SizedBox(height: 4.w),
                Text(
                    Utils.dateFmt(
                        data.createdAt!, ["yyyy", ".", "mm", ".", "dd"]),
                    style: TextStyle(
                      color: COLOR.hexColor("#AFAFAF"),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    )),
              ],
            ),
            Text(amountStr,
                style: TextStyle(
                  color: COLOR.hexColor("#DD001B"),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                )),
          ],
        ));
  }
}
