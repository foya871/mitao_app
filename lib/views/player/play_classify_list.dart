/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-29 21:53:48
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-06 17:44:14
 * @FilePath: /mitao_app/lib/src/views/player/play_classify_list.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/base_page/base_loading_widget.dart';

import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/play_list_cell/play_list_cell.dart';

import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/playlist/play_classify_model.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/player/all_play_list.dart';

class PlayClassifyList extends StatefulWidget {
  const PlayClassifyList({super.key});

  @override
  State<StatefulWidget> createState() => _PlayClassifyList();
}

class _PlayClassifyList extends State<PlayClassifyList> {
  List<PlayClassifyModel> playClassifys = [];
  bool loading = true;
  Future _initListData() async {
    final players = await httpInstance.get<PlayClassifyModel>(
        url: 'playlist/allClassifyPlaylists',
        complete: PlayClassifyModel.fromJson);
    if (players != null) {
      setState(() {
        loading = false;
        playClassifys = players;
      });
    }
  }

  @override
  void initState() {
    _initListData();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _buildItem(PlayClassifyModel value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${value.classifyName}',
              style: TextStyle(color: COLOR.hexColor('#333'), fontSize: 16.w),
            ).paddingLeft(14.w),
            Container(
              padding: EdgeInsets.only(right: 14.w),
              alignment: Alignment.centerRight,
              child: Row(
                children: [
                  Text(
                    '查看更多',
                    style: TextStyle(
                        color: COLOR.hexColor('#999'), fontSize: 12.w),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: COLOR.hexColor('#999999'),
                    size: 16.w,
                  )
                ],
              ),
            ).onOpaqueTap(() {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AllPlayList(
                            classifyId: value.classifyId!,
                            title: value.classifyName!,
                          )));
            })
          ],
        ),
        Text(
          '${value.title}',
          style: TextStyle(
            color: COLOR.hexColor(
              "#333",
            ),
            fontSize: 10.w,
          ),
        ).paddingLeft(14.w),
        value.playlists != null
            ? Container(
                margin: EdgeInsets.only(left: 14.w, top: 12.w, bottom: 18.w),
                padding: EdgeInsets.only(bottom: 20.w),
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: COLOR.hexColor('#F0F0F0')))),
                height: 160.w,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: value.playlists!.length,
                    itemBuilder: (context, idx) {
                      return PlayListCell(
                        model: value.playlists![idx],
                      ).marginRight(12.w);
                    }),
              )
            : const SizedBox.shrink()
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const BaseLoadingWidget();

    return Scaffold(
      appBar: AppBar(
          title: const Text('播单'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(
              height: 1.w,
              color: COLOR.hexColor('#F0F0F0'),
            ),
          )),
      body: KeepAliveWrapper(
        child: ListView.builder(
            padding: EdgeInsets.only(top: 20.w),
            itemCount: playClassifys.length,
            itemBuilder: (context, idx) {
              return _buildItem(playClassifys[idx]);
            }),
      ),
    );
  }
}
