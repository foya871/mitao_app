import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/ad_banner/insert_ad.dart';
import 'package:mitao_app/components/no_more/no_data.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/info_promotion_model.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';
import 'package:mitao_app/views/community/views/Info_promotion_cell.dart';

class InfoPromotionHomeListPage extends StatefulWidget {
  final int dataType;
  final int userId;
  late String classifyId;

  InfoPromotionHomeListPage({
    super.key,
    required this.dataType,
    required this.userId,
    required this.classifyId,
  });

  @override
  State createState() => _InfoPromotionHomeListPageState();
}

class _InfoPromotionHomeListPageState extends State<InfoPromotionHomeListPage> {
  late int _page = 1;
  late List<InfoPromotionModel> _infoPromotionList = [];
  final refreshController = EasyRefreshController();
  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.COMMUNITY_COMICS);

  Future<IndicatorResult> _initListData(int page) async {
    final resp = await httpInstance.get<InfoPromotionModel>(
        url: 'infoPromotion/list',
        queryMap: {
          'page': _page,
          'pageSize': 10,
          'classifyId': widget.classifyId,
        },
        complete: InfoPromotionModel.fromJson);

    if (resp == null) {
      return IndicatorResult.fail;
    }

    if (page == 1) {
      _infoPromotionList = resp;
    } else {
      _infoPromotionList.addAll(resp);
    }
    setState(() {});
    return IndicatorResult.success;
  }

  @override
  void initState() {
    _initListData(_page);
    super.initState();
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh.builder(
      controller: refreshController,
      childBuilder: (context, physics) {
        return ListView.builder(
            physics: physics,
            itemCount:
                _infoPromotionList.isNotEmpty ? _infoPromotionList.length : 1,
            itemBuilder: (context, index) {
              if (_infoPromotionList.isNotEmpty) {
                if (index > 0 &&
                    intervalNum > 0 &&
                    (index + 1) % intervalNum == 0) {
                  return Column(
                    children: [
                      InfoPromotionCell(
                        dataType: widget.dataType,
                        data: _infoPromotionList[index],
                      ),
                      InsertAd(
                        adress: AdPlaceNameEnum.COMMUNITY_COMICS,
                      ).marginOnly(bottom: 20.w),
                    ],
                  );
                }
                return InfoPromotionCell(
                  data: _infoPromotionList[index],
                  dataType: widget.dataType,
                );
              } else {
                return const NoData().marginOnly(top: 200.w);
              }
            }).marginOnly(top: 9.w);
      },
      onRefresh: () async {
        _page = 1;
        return _initListData(_page);
      },
      onLoad: () async {
        _page++;
        return _initListData(_page);
      },
    );
  }
}
