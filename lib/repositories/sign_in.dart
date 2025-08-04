import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/sign_in_info_model/sign_in_info_model.dart';
import 'package:mitao_app/model/sign_in_mission_model/sign_in_mission_model.dart';
import 'package:mitao_app/model/sign_in_prize_model/sign_in_prize_model.dart';

abstract class SignInRepository {
  Future<SignInInfoModel> fetchUserSignInInfo();

  Future<void> fetchSignin();

  Future<List<SignInMissionModel>> fetchMissions();

  /// showModule: 1-福利任务 2-开通会员
  Future<List<SignInPrizeModel>> fetchSigninPrizeList(int showModule);

  Future<void> fetchExchangeSigninPrize(int prizeId);

  Future<void> fetchSigninReceiveIntegral(int id);
}

class SiginInRepositoryImpl implements SignInRepository {
  @override
  Future<SignInInfoModel> fetchUserSignInInfo() async {
    return await httpInstance.get(
        url: 'signIn/getUserSignIn', complete: SignInInfoModel.fromJson);
  }

  @override
  Future<void> fetchSignin() async {
    return await httpInstance.post(
      url: 'signIn/checkin',
    );
  }

  @override
  Future<List<SignInMissionModel>> fetchMissions() async {
    return await httpInstance.get(
        url: 'signIn/missionList', complete: SignInMissionModel.fromJson);
  }

  /// showModule: 1-福利任务 2-开通会员
  @override
  Future<List<SignInPrizeModel>> fetchSigninPrizeList(int showModule) async {
    return await httpInstance.get(
        url: 'signIn/prizeList',
        queryMap: {
          "showModule": showModule,
        },
        complete: SignInPrizeModel.fromJson);
  }

  @override
  Future<void> fetchExchangeSigninPrize(int prizeId) async {
    return await httpInstance.post(url: 'signIn/exchange', body: {
      "prizeId": prizeId,
    });
  }

  @override
  Future<void> fetchSigninReceiveIntegral(int id) async {
    return await httpInstance.post(url: 'signIn/receiveIntegral', body: {
      "id": id,
    });
  }
}
