import 'package:flutter/widgets.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/utils/utils.dart';

class VideoPlayCountCell extends StatelessWidget {
  final int playCount;

  const VideoPlayCountCell({super.key, required this.playCount});

  @override
  Widget build(BuildContext context) {
    final text = '${Utils.numFmtCh(playCount)}次';
    final textStyle = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.xs,
    );
    return Text(text, style: textStyle);
  }
}
