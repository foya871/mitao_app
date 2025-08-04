import 'package:get/get.dart';
import 'package:mitao_app/model/picture_detail_model/picture_detail_model.dart';
import 'package:mitao_app/repositories/picture.dart';

class PicturePlayController extends GetxController {
  int portrayPicId = 0;
  var detail = PictureDetailModel();

  Future<void> initDetail() async {
    portrayPicId = int.tryParse(Get.parameters['portrayPicId'] ?? '') ?? 0;

    final result =
        await PictureRepositoryImpl().fetchPictureDetailById(portrayPicId);
    detail = result;
    update();
  }
}
