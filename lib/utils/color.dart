// ignore_for_file: constant_identifier_names

/*
 * @Author: wangdazhuang
 * @Date: 2024-07-16 14:09:53
 * @LastEditTime: 2024-09-23 20:22:38
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/utils/color.dart
 */
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

class COLOR {
  COLOR._();

  /// 4位 COLOR.hexColor("#999")
  /// 7位 COLOR.hexCOlor('#2e233e')
  static Color hexColor(String hexString) {
    final buffer = StringBuffer();
    //#fff
    bool isFour = hexString.length == 4;
    if (hexString.length == 6 || hexString.length == 7 || isFour) {
      buffer.write('ff');
    }
    buffer.write(hexString.replaceFirst('#', ''));
    if (isFour) {
      buffer.write(hexString.substring(1));
    }
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  ///随机颜色
  static Color randomColor() {
    return Color.fromRGBO(Random().nextInt(256), Random().nextInt(256),
        Random().nextInt(256), 1.0);
  }

  static const themColor = Color(0xFFffffff);
  static const primaryColor = Color(0xffd8201d);
  static const white = Color(0xFFffffff);
  static const black = Color(0xFF000000);
  static const color_D8201D = Color(0xFFD8201D);
  static const playerThemeColor = Color(0xFFd8201d);
  static const loading = primaryColor;

  static const transparent = Colors.transparent;

  static const color_333333 = Color(0xFF333333);
  static const color_666666 = Color(0xFF666666);
  static const color_999999 = Color(0xFF999999);
  static const color_F5F5F5 = Color(0xFFF5F5F5);
  static const color_DD001B = Color(0xFFDD001B);
  static const color_F0F0F0 = Color(0xFFF0F0F0);
  static const color_48382C = Color(0xFF48382C);
  static const color_FAF5DF = Color(0xFFFAF5DF);
  static const color_F52443 = Color(0xFFF52443);
  static const color_D7D8D9 = Color(0xFFD7D8D9);
  static const color_FFE5E5 = Color(0xFFFFE5E5);
  static const color_FF4340 = Color(0xFFFF4340);
  static const color_A4A4B2 = Color(0xFFA4A4B2);
  static const color_EFEFEF = Color(0xFFEFEFEF);
  static const color_FFDAD9 = Color(0xFFFFDAD9);
  static const color_FF0000 = Color(0xFFFF0000);
  static const color_FFB5B5 = Color(0xFFFFB5B5);
  static const color_D5D5D5 = Color(0xFFD5D5D5);
  static const color_DC143C = Color(0xFFDC143C);
  static const color_F40302 = Color(0xFFF40302);
  static const color_4490F8 = Color(0xFF4490F8);
  static const color_919192 = Color(0xFF919192);
  static const color_C2C2C2 = Color(0xFFC2C2C2);
  static const color_7E7E7E = Color(0xFF7E7E7E);
  static const color_FE6063 = Color(0xFFFE6063);
  static const color_FF9F34 = Color(0xFFFF9F34);
  static const color_FEFEFE = Color(0xFFFEFEFE);
  static const color_DBDBDB = Color(0xFFDBDBDB);
  static const color_FF004E = Color(0xFFFF004E);
  static const color_E5E5E5 = Color(0xFFE5E5E5);
  static const color_EEEEEE = Color(0xFFEEEEEE);
  static const color_F78248 = Color(0xFFF78248);
  static const color_F52C0F = Color(0xFFF52C0F);
  static const color_F5019A = Color(0xFFF5019A);
  static const color_9500F5 = Color(0xFF9500F5);
}
