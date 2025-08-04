import 'package:easy_refresh/easy_refresh.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_controller.dart';
import 'package:mitao_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/community/info_promotion_model.dart';
import 'package:mitao_app/utils/enum.dart';
import 'package:mitao_app/utils/initAdvertisementInfo.dart';

class InfoPromotionListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final int dataType;
  final int userId;
  final String classifyId;

  InfoPromotionListPageController({
    required this.dataType,
    required this.userId,
    required this.classifyId,
  });

  final _pageSize = 10;
  List<InfoPromotionModel> infoPromotionList = List<InfoPromotionModel>.of([]);
  late int intervalNum;

  @override
  void onInit() {
    intervalNum = initRuleIntervalNum(AdPlaceNameEnum.COMMUNITY_COMICS);
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    String url = '';
    Map<String, dynamic> queryMap = {};
    if (dataType == 1) {
      url = 'infoPromotion/list';
      queryMap = {
        'page': page,
        'pageSize': _pageSize,
        'classifyId': classifyId,
      };
    } else if (dataType == 2) {
      url = 'infoPromotion/person/list';
      queryMap = {
        'page': page,
        'pageSize': _pageSize,
        'userId': userId,
      };
    }

    final resp = await httpInstance.get<InfoPromotionModel>(
        url: url, queryMap: queryMap, complete: InfoPromotionModel.fromJson);

    if (resp == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    String url = '';
    Map<String, dynamic> queryMap = {};
    if (dataType == 1) {
      url = 'infoPromotion/list';
      queryMap = {
        'page': page,
        'pageSize': _pageSize,
        'classifyId': classifyId,
      };
    } else if (dataType == 2) {
      url = 'infoPromotion/person/list';
      queryMap = {
        'page': page,
        'pageSize': _pageSize,
        'userId': userId,
      };
    }

    final resp = await httpInstance.get<InfoPromotionModel>(
        url: url, queryMap: queryMap, complete: InfoPromotionModel.fromJson);

    if (resp == null) {
      return IndicatorResult.fail;
    }
    _addList(resp);
    if (resp.length < _pageSize) {
      return IndicatorResult.noMore;
    }
    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<InfoPromotionModel>? list) {
    infoPromotionList.clear();
    _addList(list);
  }

  void _addList(List<InfoPromotionModel>? list) {
    if (null != list && list.isNotEmpty) {
      infoPromotionList.addAll(list);
      update([classifyId]);
    }
  }
}
