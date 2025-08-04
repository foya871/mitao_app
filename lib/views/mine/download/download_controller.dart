import 'package:get/get.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/m3u8_download/local_server.dart';
import 'package:mitao_app/utils/m3u8_download/m3u8_download_record.dart';
import 'package:mitao_app/utils/m3u8_download/m3u8_download_record_state.dart';

import '../../storage_service.dart';
import '../../../utils/m3u8_download/m3u8_downloader_manager.dart';

class DownloadController extends GetxController {
  void onTap(M3u8DownloadRecord record) {
    if (record.isSuccess) {
      final url = LocalServer.remoteM3u82Local(videoId: record.videoId);
      Get.toComonVideoPlay(url: url);
      return;
    }
    if (record.isWaiting) {
      M3u8DownloadManager.cancel(record.videoId);
    } else if (record.isError) {
      record.state = M3u8DownloadRecordStateEnum.waiting;
      M3u8DownloadManager.register(record);
    } else if (record.isCancel) {
      record.state = M3u8DownloadRecordStateEnum.waiting;
      M3u8DownloadManager.register(record);
    }
    update();
  }

  void clearAll() async {
    final items = M3u8DownloadManager.allRecordsByCreatedAtDesc.toList();
    if (items.isEmpty) return;
    for (final e in items) {
      await Get.find<StorageService>().deleteM3u8DownloadRecord(e.videoId);
    }
    update();
  }
}
