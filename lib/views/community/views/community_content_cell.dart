import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/utils/color.dart';

class CommunityContentCell extends StatelessWidget {
  const CommunityContentCell({
    super.key,
    required this.data,
    this.showTopics = false,
  });

  final CommunityModel data;
  final bool showTopics;

  @override
  Widget build(BuildContext context) {
    final topics = data.topicNames?.map((e) => "#$e").join(" ") ?? "";
    final text = "$topics${data.title}";
    return showTopics
        ? EasyRichText(
            text,
            defaultStyle: TextStyle(
              color: COLOR.color_333333,
              fontSize: 14.w,
            ),
            patternList: [
              EasyRichTextPattern(
                targetString: topics,
                style: TextStyle(
                  color: COLOR.color_FF4340,
                  fontSize: 14.w,
                ),
              )
            ],
          )
        : TextView(
            text: data.title ?? '',
            color: COLOR.hexColor('#333333'),
            fontSize: 14.w,
            fontWeight: FontWeight.w600,
          );
  }
}
