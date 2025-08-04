import '../../../../model/station_model.dart';
import 'home_tab_base_controller.dart';

typedef StationOrVideoBaseModel = dynamic;

abstract class HomeTabStationsBaseController
    extends HomeTabBaseController<StationModel> {
  HomeTabStationsBaseController(super.classify);
}
