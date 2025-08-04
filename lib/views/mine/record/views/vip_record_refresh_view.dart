import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/views/mine/record/controllers/vip_record_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VipRecordRefreshView extends StatefulWidget {
  const VipRecordRefreshView({super.key});

  @override
  State<StatefulWidget> createState() => _VipRecordRefreshState();
}

class _VipRecordRefreshState extends State<VipRecordRefreshView> {
  List<int> _items = List.generate(2, (index) => index);
  final _controller = EasyRefreshController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    Get.delete<VipRecordController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
        controller: _controller,
        header: ClassicHeader(
          processingText: '加载中...',
          readyText: '加载中...',
          processedText: '加载完成',
          showMessage: false,
          armedText: '加载中...',
          dragText: '加载中...',
          noMoreText: '加载完成',
          failedText: '加载完成',
          messageText: '加载完成',
          succeededIcon: const Icon(null),
          textStyle: TextStyle(
            color: Styles.color.whiteText,
          ),
        ),
        footer: ClassicFooter(
          dragText: '正在努力加载...',
          armedText: '正在努力加载...',
          noMoreText: '到底啦',
          showMessage: false,
          readyText: '正在努力加载...',
          processingText: '正在努力加载...',
          processedText: '到底啦',
          failedText: '到底啦',
          noMoreIcon: const Icon(null),
          textStyle: TextStyle(
            color: Styles.color.whiteText,
          ),
        ),
        onRefresh: () async {
          // await Future.delayed(Duration(seconds: 2));
          setState(() {
            _items = List.generate(2, (index) => index);
          });
          _controller.finishRefresh();
        },
        onLoad: () async {
          // await Future.delayed(Duration(seconds: 2));
          setState(() {
            _items.addAll(List.generate(2, (index) => index));
          });
          _controller.finishLoad();
        },
        child: Padding(
          padding: EdgeInsets.only(left: 10.w, right: 10.w),
          child: ListView.builder(
            itemBuilder: (context, index) {
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {},
                // child: const VipRecordItem(),
                child: Container(),
              );
            },
            itemCount: _items.length,
          ),
        ));
  }
}
