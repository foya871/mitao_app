import 'package:flutter/painting.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../../routes/routes.dart';
import '../../../storage_service.dart';

class MineSettingController extends GetxController {
  final mCacheManager = DefaultCacheManager();

  final service = Get.find<StorageService>();
  var imageCachesize = "0 M".obs;
  var version = ''.obs;
  var isAppLock = false.obs;

  Future<void> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version.value = packageInfo.version;
  }

  void openAppLock() {
    if (isAppLock.value == true) {
      service.saveMineAppLock(false);
      isAppLock.value = false;
    } else {
      service.saveMineAppLock(true);
      isAppLock.value = true;
    }
  }

  void changeAppIcon() {
    if (service.isChangeAppIcon == true) {
      service.saveChangeAppIcon(false);
    } else {
      service.saveChangeAppIcon(true);
    }
  }

  @override
  void onInit() {
    isAppLock.value = service.isAppLock;
    getImageCacheSize();
    getAppVersion();
    super.onInit();
  }

  getImageCacheSize() async {
    ImageCache? imageCache = PaintingBinding.instance?.imageCache;
    if (imageCache != null) {
      int byte = imageCache.currentSizeBytes;
      if (byte >= 0 && byte < 1024) {
        imageCachesize.value = '$byte B';
      }
      if (byte >= 1024 && byte < 1024 * 1024) {
        double size = (byte * 1.0 / 1024);
        String sizeStr = size.toStringAsFixed(2);
        imageCachesize.value = '$sizeStr KB';
      } else {
        double size = (byte * 1.0 / 1024) / 1024;
        String sizeStr = size.toStringAsFixed(2);
        imageCachesize.value = '$sizeStr MB';
      }
    }
  }

  clearImageCacheSize() {
    ImageCache? imageCache = PaintingBinding.instance?.imageCache;
    if (imageCache != null) {
      imageCache.clear();
    }
  }

  Future<void> onClick(int index) async {
    switch (index) {
      case 1:
        if (service.lockPassword.isEmpty) {
          final result = await Get.toNamed(Routes.setpassword);
          if (result) {
            isAppLock.value = service.isAppLock;
          }
          return;
        }
        openAppLock();
        break;
      case 2:
        changeAppIcon();
        break;
      case 3:
        clearImageCacheSize();
        getImageCacheSize();
        break;
      case 4:
        final result = await Get.toNamed(Routes.setpassword);
        if (result) {
          isAppLock.value = service.isAppLock;
        }
        break;
      case 5:
        Get.toNamed(Routes.changedesktoppage);
        break;
    }
  }
}
