import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';

class CommunityTagCell extends StatelessWidget {
  final CommunityModel data;

  const CommunityTagCell({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return data.topic != null
        ? Column(
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    height: 22.w,
                    decoration: BoxDecoration(
                      color: COLOR.hexColor('#FFE5E5'),
                      borderRadius: BorderRadius.circular((4)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        SizedBox(width: 6.w),
                        Image.asset(
                          'assets/community/icon_community_label.png',
                          width: 12.w,
                          height: 12.w,
                        ),
                        SizedBox(width: 6.w),
                        TextView(
                          text: data.topic ?? '',
                          color: COLOR.hexColor('#FF4340'),
                          fontSize: 11.w,
                        ),
                        SizedBox(width: 6.w),
                      ],
                    ),
                  ),
                ],
              ).onOpaqueTap(() {
                Get.toTopicDetail(name: data.topic ?? '');
              }),
              SizedBox(height: 20.w),
            ],
          )
        : const SizedBox.shrink();
  }
}
