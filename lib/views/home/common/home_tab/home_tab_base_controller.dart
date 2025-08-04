import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../model/classify/classify_models.dart';

abstract class HomeTabBaseController<E> extends BaseRefreshSimpleController<E> {
  final ClassifyModel classify;

  HomeTabBaseController(this.classify);
}

abstract class HomeTabBaseShareTabContorller
    extends BaseRefreshShareTabController {
  final ClassifyModel classify;

  HomeTabBaseShareTabContorller(this.classify, {required super.enableJump});
}

abstract class HomeTabBaseCustomController extends GetxController {
  final ClassifyModel classify;

  HomeTabBaseCustomController(this.classify);
}
