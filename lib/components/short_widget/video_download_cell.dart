import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/assets/assets.dart';
import 'package:mitao_app/components/text_view.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/m3u8_download/m3u8_download_notify_state.dart';

import '../../assets/styles.dart';
import '../../utils/extension.dart';
import '../../utils/logger.dart';
import '../../utils/m3u8_download/m3u8_download_record.dart';
import '../../utils/m3u8_download/m3u8_downloader_manager.dart';
import '../ImageView.dart';
import 'video_duration_cell.dart';
import 'video_type_banner.dart';

class VideoDownloadCell extends StatelessWidget {
  final M3u8DownloadRecord record;
  final double? height;
  M3u8DownloadNotifyState downState = M3u8DownloadNotifyState.none;
  final void Function(M3u8DownloadRecord) onTap;
  VideoDownloadCell(
      {super.key, required this.record, double? height, required this.onTap})
      : height = 104.w;

  Widget _buildCover() => ImageView(
        src: record.cover,
        width: 182.w,
        height: height,
        borderRadius: Styles.borderRadius.m,
        fit: BoxFit.cover,
      );

  Widget _buildVideoType() => VideoTypeBanner(
        videoType: record.videoType,
        price: record.price,
        showFree: true,
      );

  Widget _buildPlayTime() => VideoDurationCell(playTime: record.playTime);

  Widget _buildLeading() => Stack(
        children: [
          _buildCover(),
          Positioned(top: 0, right: 0, child: _buildVideoType()),
          Positioned(bottom: 6.3, right: 5.7.w, child: _buildPlayTime()),
        ],
      );

  Widget _buildTitle() => Text(
        record.title ?? '',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildProgressIndicator(M3u8DownloadNotifyState state, double value) {
    String statue = '';
    String src = '';
    Color color = COLOR.color_FF4340;
    Color progressColor = COLOR.color_FF4340;
    String totalSize = dealwithSize(record.size / (1024 * 1024));
    String currentSize = dealwithSize((record.size * value) / (1024 * 1024));

    if (state == M3u8DownloadNotifyState.downloading) {
      src = Assets.download_progress;
      color = Colors.grey;
      record.downloadSize = (record.size * value).toInt();
      statue = '下载中';
    } else if (state == M3u8DownloadNotifyState.waiting) {
      src = Assets.download_wait;
      color = Colors.grey;
      record.downloadSize = (record.size * value).toInt();
      statue = '等待中';
    } else if (state == M3u8DownloadNotifyState.cancel) {
      src = Assets.download_pause;
      currentSize = dealwithSize(record.downloadSize / (1024 * 1024));
      value = record.downloadSize / record.size;
      color = Colors.grey;
      statue = '已暂停';
      progressColor = COLOR.hexColor('#555555');
    } else if (state == M3u8DownloadNotifyState.success) {
      src = Assets.download_completed;
      color = COLOR.color_FF4340;
      record.downloadSize = record.size;
      statue = '已完成';
    } else {
      src = Assets.download_wait;
      color = COLOR.color_FF4340;
      statue = '下载失败';
    }
    String progresStr = '$currentSize /$totalSize';
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              src,
              width: 14.w,
              height: 11.w,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(
                    backgroundColor: Colors.grey,
                    color: progressColor,
                    minHeight: 3.4.w,
                    value: value,
                    borderRadius: BorderRadius.circular(2.5.w),
                  ),
                ],
              ),
            ),
          ],
        ),
        10.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextView(text: statue, fontSize: 12.w, color: color),
            TextView(
                text: progresStr,
                fontSize: 12.w,
                color: state == M3u8DownloadNotifyState.error
                    ? COLOR.color_FF4340
                    : Colors.grey),
          ],
        )
      ],
    );
  }

  String dealwithSize(double byte) {
    double size = (byte * 1.0);
    String sizeStr = size.toStringAsFixed(1);
    return '${sizeStr}M';
  }

  // 下载成功
  Widget _buildProgressSuccess() =>
      _buildProgressIndicator(M3u8DownloadNotifyState.success, 1.0);
  // 等待下载
  Widget _buildProgressWaiting() =>
      _buildProgressIndicator(M3u8DownloadNotifyState.waiting, 0.0);
  //下载失败
  Widget _buildProgressFail() =>
      _buildProgressIndicator(M3u8DownloadNotifyState.error, 0.0);
  //取消下载了
  Widget _buildProgressCancel() =>
      _buildProgressIndicator(M3u8DownloadNotifyState.cancel, 0.0);
  //下载中
  Widget _buildProgressDownloading(double value) =>
      _buildProgressIndicator(M3u8DownloadNotifyState.downloading, value);

  // 加载视图
  Widget _buildProgress() {
    if (record.isError) {
      return _buildProgressFail();
    } else if (record.isSuccess) {
      return _buildProgressSuccess();
    } else if (record.isCancel) {
      return _buildProgressCancel();
    }
    final notifier = M3u8DownloadManager.getNotifier(record.videoId);
    if (notifier == null) {
      logger.d('${record.title} download 未注册');
      return const SizedBox.shrink();
    }
    // logger.d('${record.title}监听');
    return ValueListenableBuilder(
        valueListenable: notifier,
        builder: (context, value, _) {
          downState = value.state;
          if (value.state.isNone) {
            // 不会到这里
            assert(false, 'state none in download page');
            return const SizedBox.shrink();
          } else if (value.state.isWaiting) {
            return _buildProgressWaiting();
          } else if (value.state.isDownloading) {
            return _buildProgressDownloading(value.progress ?? 0.0);
          } else if (value.state.isSuccess) {
            return _buildProgressSuccess();
          } else if (value.state.isCancel) {
            return _buildProgressCancel(); //暂停
          } else {
            return _buildProgressFail();
          }
        });
  }

  Widget _buildTrailing() => Expanded(
        child: SizedBox(
          height: height,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitle(),
              SizedBox(height: 12.w),
              _buildProgress(),
            ],
          ).paddingVertical(4.w),
        ).marginLeft(15.w),
      );

  void _tap() {
    onTap(record);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildLeading(),
        _buildTrailing(),
      ],
    ).onOpaqueTap(_tap);
  }
}
