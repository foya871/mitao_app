import 'dart:async';
import 'package:get/get.dart';
import '../http/api/api.dart';
import '../model/ai/ai_models.dart';
import '../model/classify/classify_models.dart';
import '../model/deduct/deduct_models.dart';
import '../utils/logger.dart';

class AppService extends GetxService {
  // 暂时没有提供obs, 手动update, 有需要再改
  List<ClassifyModel> homeTabs = <ClassifyModel>[];
  List<ClassifyModel> animeTabs = <ClassifyModel>[];
  // 暂时没有提供obs, 手动update, 有需要再改
  AiEntranceConfigModel aiEntrance = AiEntranceConfigModel.empty();
  DeductTypeModel? deducts;

  String? androidLandURL;
  // <error>
  Completer<Object?> networkInitCompleter = Completer();

  Future<Object?> sendNetworkInitReq() {
    Future.wait([
      updateClassifyTabs(),
      updateDeducts(),
      Api.fetchAILink(),
      getSharedLink(),
    ]).then((_) {
      if (homeTabs.isEmpty || animeTabs.isEmpty) {
        networkInitCompleter.complete('首页初始化失败');
      } else {
        networkInitCompleter.complete(null);
      }
    }).onError((err, stack) {
      networkInitCompleter.complete(err ?? '初始化失败');
    });
    return networkInitCompleter.future;
  }

  Future<bool> updateClassifyTabs() async {
    final homeFuture = Api.fetchHomeClasifyList();
    final animeFuture = Api.fetchAnimeClasifyList();
    final home = await homeFuture;
    final anime = await animeFuture;
    if (home != null) {
      homeTabs.clear();
      homeTabs.addAll(home.where((e) => e.appShow));
    }
    if (anime != null) {
      animeTabs.clear();
      animeTabs.addAll(anime.where((e) => e.appShow));
    }
    return true;
  }

  Future updateDeducts() async {
    final resp = await Api.fetchDeductType();
    if (resp?.status == true) {
      deducts = resp;
    }
  }

  ///作为安卓更新用的
  Future getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      androidLandURL = result?.url ?? '';
    } catch (e) {
      logger.d('$e');
    }
  }
}
