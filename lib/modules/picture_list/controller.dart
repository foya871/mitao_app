import 'package:get/get.dart';
import 'package:mitao_app/model/picture_cell_model/picture_cell_model.dart';
import 'package:mitao_app/repositories/picture.dart';

class PictureListController extends GetxController {
  final _pictureList = <PictureCellModel>[].obs;

  List<PictureCellModel> get pictureList => _pictureList;

  bool checkIsFinish() {
    return _pictureList.length < 10 * _page;
  }

  // 添加更新方法
  void updatePictureList(List<PictureCellModel> newPictures) {
    _pictureList.assignAll(newPictures);
    update();
  }

  // 添加重置方法
  void resetPictureList() {
    _pictureList.clear();
    update();
  }

  // 添加加长方法
  void extendPictureList(List<PictureCellModel> additionalPictures) {
    _pictureList.addAll(additionalPictures);
    update();
  }

  int _page = 1;

  void incPage() {
    _page += 1;
  }

  void resetPage() {
    _page = 1;
  }

  Future<void> fetch() async {
    final result = await PictureRepositoryImpl().fetchPictureList(page: _page);
    if (_page == 1) {
      resetPictureList();
      updatePictureList(result);
    } else if (_page > 1) {
      extendPictureList(result);
    }
  }

  Future<void> easyRefresh() async {
    resetPage();
    await fetch();
  }

  Future<void> easyLoadMore() async {
    incPage();
    await fetch();
  }
}
