import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/model/community/community_model.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/community_ranking_cell.dart';
import 'package:mitao_app/views/community/views/community_release_view.dart';

import '../../../generate/app_image_path.dart';

class CommunityRankingListPage extends StatefulWidget {
  const CommunityRankingListPage({super.key});

  @override
  State createState() => _CommunityRankingListPageState();
}

class _CommunityRankingListPageState extends State<CommunityRankingListPage> {
  late List<CommunityModel> _communityList = [];

  Future _initListData() async {
    final resp = await Api.getRankDynamicList();

    setState(() {
      if (resp != null) {
        _communityList = resp;

        if (_communityList.length > 10) {
          _communityList = _communityList.sublist(0, 10);
        }
      }
    });
  }

  @override
  void initState() {
    _initListData();
    super.initState();
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: COLOR.themColor,
      child: Stack(
        children: <Widget>[
          Image.asset(
            'assets/community/icon_community_banking.png',
            width: double.infinity,
            height: 200.w,
            fit: BoxFit.cover,
          ),
          Positioned(
              top: 40,
              left: 0,
              child: Padding(
                padding: EdgeInsets.all(15.w),
                child: Image.asset(
                  AppImagePath.images_icons_base_ic_back_white,
                  width: 9.w,
                  height: 16.w,
                ),
              ).onOpaqueTap(() {
                onBackClick(context);
              })),
          Positioned(
            top: 212.w,
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomScrollView(
              slivers: <Widget>[
                SliverList.builder(
                  itemCount:
                      _communityList.isNotEmpty ? _communityList.length : 1,
                  itemBuilder: (context, index) {
                    if (_communityList.isNotEmpty) {
                      return CommunityRankingCell(
                        data: _communityList[index],
                        index: index,
                      ).onOpaqueTap(() {
                        Get.toCommunityDetail(
                            dynamicId: _communityList[index].dynamicId ?? 0);
                      });
                    } else {
                      return const NoData().marginOnly(top: 200.w);
                    }
                  },
                ),
              ],
            ),
          ),
          const CommunityReleaseView(),
        ],
      ),
    );
  }
}
