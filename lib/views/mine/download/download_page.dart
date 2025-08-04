/*
 * @Author: wangdazhuang
 * @Date: 2024-10-16 19:14:58
 * @LastEditTime: 2024-10-16 19:26:28
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/mine/download/download_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/views/mine/download/download_controller.dart';

import '../../../components/no_more/no_data_sliver_list.dart';
import '../../../components/short_widget/video_download_cell.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../../../utils/m3u8_download/m3u8_downloader_manager.dart';

class DownloadPage extends StatelessWidget {
  DownloadPage({super.key});

  final DownloadController controller = Get.put(DownloadController());

  AppBar _buildAppBar() => AppBar(
        title: const Text('离线下载'),
        titleTextStyle: TextStyle(
          fontSize: 17,
          color: COLOR.hexColor('#333333'),
          fontWeight: FontWeight.w600,
        ),
      );

  Widget _buildBody() {
    final records = M3u8DownloadManager.allRecordsByCreatedAtDesc.toList();
    return CustomScrollView(
      slivers: [
        NoDataSliverList.separated(
          itemCount: records.length,
          itemBuilder: (_, index) => VideoDownloadCell(
            record: records[index],
            onTap: controller.onTap,
          ),
          separatorBuilder: (_, __) => SizedBox(height: 10.w),
        )
      ],
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: _buildAppBar(),
      body: GetBuilder<DownloadController>(
        init: controller,
        builder: (_) => _buildBody(),
      ));
}
