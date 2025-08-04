import 'package:freezed_annotation/freezed_annotation.dart';

part 'sys_partner_model.freezed.dart';
part 'sys_partner_model.g.dart';

@freezed
class SysPartnerModel with _$SysPartnerModel {
  factory SysPartnerModel({
    String? icon,
    String? id,
    String? link,
    String? name,
  }) = _SysPartnerModel;

  factory SysPartnerModel.fromJson(Map<String, dynamic> json) =>
      _$SysPartnerModelFromJson(json);
}
