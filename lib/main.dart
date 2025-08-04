/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2024-10-24 18:54:32
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /mitao_app/lib/main.dart
 */

import 'package:media_kit/media_kit.dart';
import 'package:mitao_app/app.dart';
import 'package:mitao_app/app_prepare.dart';
import 'package:flutter/material.dart';

void main() async {
  MediaKit.ensureInitialized();
  await AppPrepare.init();
  runApp(const MainApp());
}
