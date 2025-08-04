import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_mission_model.freezed.dart';
part 'sign_in_mission_model.g.dart';

@freezed
class SignInMissionModel with _$SignInMissionModel {
  factory SignInMissionModel({
    int? integral,
    String? missionDesc,
    int? missionId,
    String? missionLogo,
    String? missionName,

    /// "任务详细类型 (1-评论/回复; 2-分享邀请; 3-社区发帖; 4-首次充值; 5-购买金币视频; 6-签到; 10-兑换)"
    int? missionType,
    bool? single,
    int? status,
  }) = _SignInMissionModel;

  factory SignInMissionModel.fromJson(Map<String, dynamic> json) =>
      _$SignInMissionModelFromJson(json);
}
