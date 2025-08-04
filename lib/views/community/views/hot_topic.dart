import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/model/community/community_topic_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/utils.dart';

class HotTopic extends StatelessWidget {
  final CommunityTopicModel topic;

  const HotTopic({super.key, required this.topic});

  Widget _buildCover() {
    return ClipRRect(
      borderRadius: Styles.borderRaidus.xs,
      child: ImageView(
        src: topic.logo!,
        width: 45.w,
        height: 45.w,
        fit: BoxFit.cover,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            _buildCover(),
            SizedBox(width: 5.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  '#${topic.name}',
                  style: TextStyle(
                      color: COLOR.hexColor('#000000'),
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500),
                ),
                Text(
                  '${Utils.numFmtCh(topic.participate!)}人参与',
                  style: TextStyle(
                      color: COLOR.hexColor('#666666'),
                      fontSize: 10.w,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 14.w)
      ],
    );
  }
}
