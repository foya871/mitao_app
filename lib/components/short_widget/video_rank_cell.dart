import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/assets.dart';
import '../../assets/styles.dart';

class VideoRankCell extends StatelessWidget {
  final int rank;

  const VideoRankCell({super.key, required this.rank});
  @override
  Widget build(BuildContext context) {
    String bg = Assets.homeRank;
    if (rank == 1) {
      bg = Assets.homeRank1;
    } else if (rank == 2) {
      bg = Assets.homeRank2;
    } else if (rank == 3) {
      bg = Assets.homeRank3;
    }

    return Container(
      width: 52.w,
      height: 19.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(bg)),
      ),
      child: Center(
        child: Text(
          'TOP$rank',
          style: TextStyle(
            color: Styles.color.whiteText,
            fontSize: Styles.fontSize.s,
          ),
        ),
      ),
    );
  }
}
