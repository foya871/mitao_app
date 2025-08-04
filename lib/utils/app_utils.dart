import 'package:flutter/services.dart';

import '../components/easy_toast.dart';
import 'logger.dart';

class AppUtils {
  static copyToClipboard(String content) async {
    try {
      if (content.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: content));
        EasyToast.show("复制成功");
      }
    } catch (e) {
      logger.e(e);
      EasyToast.show("复制失败");
    }
  }
}
