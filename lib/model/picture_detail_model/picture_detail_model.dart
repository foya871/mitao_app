import 'package:freezed_annotation/freezed_annotation.dart';

part 'picture_detail_model.freezed.dart';
part 'picture_detail_model.g.dart';

@freezed
class PictureDetailModel with _$PictureDetailModel {
  factory PictureDetailModel({
    String? coverImg,
    int? fakeFavoritesNum,
    int? fakeWatchTimes,
    bool? favorite,
    List<String>? imgList,
    int? imgNum,
    int? portrayPicId,
    String? title,
  }) = _PictureDetailModel;

  factory PictureDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PictureDetailModelFromJson(json);
}
