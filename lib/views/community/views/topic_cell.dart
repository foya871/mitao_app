import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/model/community/community_topic_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/utils.dart';

class TopicCell extends StatelessWidget {
  final CommunityTopicModel topic;

  const TopicCell({super.key, required this.topic});

  Widget _buildUserHead(String? url, int index) {
    double offset = index * -8;
    return Transform.translate(
      offset: Offset(offset, 0), // X轴偏移
      child: ImageView(
        src: '$url',
        width: 15.w,
        height: 15.w,
        borderRadius: BorderRadius.circular(20.w),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String url01 = '';
    String url02 = '';
    String url03 = '';
    if (topic.participateLogo != null) {
      if (topic.participateLogo!.isNotEmpty) {
        if (topic.participateLogo!.length == 1) {
          url01 = topic.participateLogo![0];
        }
        if (topic.participateLogo!.length == 2) {
          url02 = topic.participateLogo![1];
        }
        if (topic.participateLogo!.length == 3) {
          url03 = topic.participateLogo![2];
        }
      }
    }
    return Row(
      children: [
        Expanded(
            child: Row(
          children: <Widget>[
            ImageView(
              src: topic.logo ?? '',
              width: 50.w,
              height: 50.w,
              borderRadius: Styles.borderRaidus.xs,
            ),
            SizedBox(width: 4.w),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  topic.name ?? '',
                  style: TextStyle(
                      color: COLOR.hexColor('#000000'),
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500),
                ),
                Text(
                  topic.introduction ?? '',
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: COLOR.hexColor('#666666'),
                      fontSize: 11.w,
                      fontWeight: FontWeight.w400),
                ),
              ],
            )),
          ],
        )),
        Row(
          children: <Widget>[
            Column(
              children: <Widget>[
                Text(
                  '${Utils.numFmtCh(topic.participate ?? 0)}人参与',
                  style: TextStyle(
                      color: COLOR.hexColor('#666666'),
                      fontSize: 11.w,
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  width: 35.w,
                  // child: ListView.builder(
                  //     physics: const NeverScrollableScrollPhysics(),
                  //     shrinkWrap: true,
                  //     scrollDirection: Axis.horizontal,
                  //     itemCount: topic.participateLogo?.length,
                  //     itemBuilder: (context, index) {
                  //       List<String>? participants =
                  //           topic.participateLogo ?? [];
                  //       return participants.isEmpty
                  //           ? const SizedBox.shrink()
                  //           : _buildUserHead(
                  //           participants[index], index);
                  //     }),
                  child: Stack(
                    children: <Widget>[
                      ImageView(
                        src: url01,
                        width: 15.w,
                        height: 15.w,
                        borderRadius: BorderRadius.circular(15.w),
                      ),
                      Positioned(
                        right: 10.w,
                        child: ImageView(
                          src: url02,
                          width: 15.w,
                          height: 15.w,
                          borderRadius: BorderRadius.circular(15.w),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: ImageView(
                          src: url03,
                          width: 15.w,
                          height: 15.w,
                          borderRadius: BorderRadius.circular(15.w),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Icon(
              weight: 5.w,
              Icons.chevron_right,
              color: COLOR.hexColor('#AEAEAE'),
            ),
          ],
        ),
      ],
    );
  }
}
