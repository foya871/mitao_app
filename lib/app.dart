/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-03-15 14:33:45
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/app.dart
 */

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/routes/pages.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/views/user_service.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/consts.dart';
import 'package:mitao_app/utils/logger.dart';
import 'package:mitao_app/views/main/controllers/main_controller.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const initialRoute = Routes.launch;
    return ScreenUtilInit(
      designSize: const Size(400, 690),
      child: GetMaterialApp(
        theme: ThemeData(
          primaryColor: Colors.black,
          scaffoldBackgroundColor: Styles.color.bgColor,
          textTheme: TextTheme(
            bodySmall: TextStyle(color: Styles.color.primaryText),
            bodyLarge: TextStyle(color: Styles.color.primaryText),
            bodyMedium: TextStyle(color: Styles.color.primaryText),
          ),
          actionIconTheme: ActionIconThemeData(
            backButtonIconBuilder: (_) =>
                const Icon(Consts.defaultBackButtonIcon),
          ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            // scrolledUnderElevation: 0.0,
            backgroundColor: Styles.color.bgColor,
            titleTextStyle: TextStyle(
              fontSize: 16, // Styles.fontSize.appBarTitle,
              color: Styles.color.primaryText,
              fontWeight: FontWeight.bold,
            ),
            elevation: 0.01,
            shadowColor: Colors.white.withOpacity(0.5),
            iconTheme: IconThemeData(color: COLOR.hexColor('#999999')),
            surfaceTintColor: COLOR.hexColor('#ffffff'),
            actionsIconTheme:
                IconThemeData(color: Styles.color.appBarIconColor),
            toolbarTextStyle: TextStyle(color: Styles.color.primaryText),
          ),
        ),
        initialRoute: initialRoute,
        getPages: Pages.pages,
        navigatorObservers: [CustomNavigatorObserver()],
        builder: (context, child) {
          return FlutterSmartDialog(child: child);
        },
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  static const videoRelatedRouteWhiteList = [
    Routes.shortvideoplayer,
    Routes.douYin,
    Routes.videoplay
  ];

  @override
  void didPop(Route route, Route? previousRoute) {
    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }

    final playName = previousRoute?.settings.name ?? '';
    final isLand =
        MediaQuery.of(Get.context!).orientation == Orientation.landscape;
    final isVideo = playName.startsWith(Routes.videoplay) ||
        playName.startsWith(Routes.commonplayer) ||
        playName.startsWith(Routes.douYin);
    if (isVideo && isLand && !kIsWeb) {
      ///
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    }

    final index = mainvc?.currentIndex.value;
    if (index == MainController.mineIndex &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith("/home/")) {
      Get.find<UserService>().updateAll();
    }
    super.didPop(route, previousRoute);
  }
}
