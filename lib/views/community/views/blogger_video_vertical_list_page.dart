import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_page/base_loading_widget.dart';
import 'package:mitao_app/components/keep_alive_wrapper.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/pay/play_list_model.dart';
import 'package:mitao_app/views/community/views/blogger_video_cell.dart';

class BloggerVideoVerticalListPage extends StatefulWidget {
  const BloggerVideoVerticalListPage({
    super.key,
    required this.dataType,
    required this.userId,
  });

  final int dataType;
  final int userId;

  @override
  State createState() => _BloggerVideoVerticalListPageState();
}

class _BloggerVideoVerticalListPageState
    extends State<BloggerVideoVerticalListPage> {
  late int _page = 1;
  final _pageSize = 20;
  var videos = <PlayListModel>[];
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    final result = await Api.getPlaylist(
      type: widget.dataType,
      userId: widget.userId,
      page: page,
      pageSize: _pageSize,
    );

    if (result == null) {
      setState(() {
        shouldShowDialog = false;
      });
      return IndicatorResult.fail;
    }

    setState(() {
      if (page == 1) {
        videos = result ?? [];
      } else {
        videos.addAll(result ?? []);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    super.initState();
    initListData(_page);
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async {
          _page = 1;
          return initListData(_page);
        },
        onLoad: () async {
          _page++;
          return initListData(_page);
        },
        child: shouldShowDialog != true
            ? ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: videos.isNotEmpty ? videos.length : 1,
                itemBuilder: (context, index) {
                  if (videos.isNotEmpty) {
                    return BloggerVideoCell(
                      data: videos[index],
                    );
                  } else {
                    return const NoData().marginOnly(top: 150.w);
                  }
                },
              ).marginOnly(left: 14.w, right: 14.w)
            : const BaseLoadingWidget(),
      ),
    );
  }
}
