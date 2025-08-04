import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_widget.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/views/community/controllers/community_list_page_controller.dart';
import 'package:mitao_app/views/community/views/community_cell.dart';

class CommunityListPage extends StatefulWidget {
  final int dataType;
  final bool hideTopView;
  final int userId;
  final String topic;

  const CommunityListPage({
    super.key,
    required this.dataType,
    required this.hideTopView,
    required this.userId,
    required this.topic,
  });

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  @override
  void initState() {
    final dataType = widget.dataType;
    Get.lazyPut(
        () => CommunityListPageController(
              dataType: dataType,
              userId: widget.userId,
              topic: widget.topic,
            ),
        tag: dataType.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dataType = widget.dataType;
    final controller =
        Get.find<CommunityListPageController>(tag: dataType.toString());
    return BaseRefreshWidget(
      controller,
      child: GetBuilder<CommunityListPageController>(
        id: dataType,
        tag: dataType.toString(),
        builder: (_) {
          return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount:
                  _.communityList.isNotEmpty ? _.communityList.length : 1,
              itemBuilder: (context, index) {
                if (_.communityList.isNotEmpty) {
                  return CommunityCell(
                    data: _.communityList[index],
                    hideTopView: widget.hideTopView,
                    isAttentionType: true,
                  );
                } else {
                  return const NoData().marginOnly(top: 200.w);
                }
              });
        },
      ),
    );
  }
}
