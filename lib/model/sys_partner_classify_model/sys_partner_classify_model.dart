import 'package:freezed_annotation/freezed_annotation.dart';

part 'sys_partner_classify_model.freezed.dart';
part 'sys_partner_classify_model.g.dart';

@freezed
class SysPartnerClassifyModel with _$SysPartnerClassifyModel {
  factory SysPartnerClassifyModel({
    int? classifyId,
    String? classifyTitle,
    int? type,
  }) = _SysPartnerClassifyModel;

  factory SysPartnerClassifyModel.fromJson(Map<String, dynamic> json) =>
      _$SysPartnerClassifyModelFromJson(json);
}
