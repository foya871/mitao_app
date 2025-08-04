part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiUser on _Api {
  // 关注
  Future<bool> attentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: '/user/attention',
        body: {'toUserId': userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 取消关注
  Future<bool> cancelAttentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: '/user/attention/cancel',
        body: {'toUserId': userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // toogle关注
  Future<bool> toogleAttentionUser(int userId, {required bool? attention}) =>
      attention == true ? cancelAttentionUser(userId) : attentionUser(userId);

  ///修改用户信息
  Future<bool> userModifyInfo({
    String logo = '',
    String nickName = '',
    String code = '',
    int? gender,
    int? age,
    String label = '',
    String personSign = '',
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        'nickName': nickName,
        'gender': gender,
        'age': age,
      };
      if (logo.isNotEmpty) {
        queryMap['logo'] = logo;
      }
      if (code.isNotEmpty) {
        queryMap['code'] = code;
      }
      if (label.isNotEmpty) {
        queryMap['label'] = label;
      }
      if (personSign.isNotEmpty) {
        queryMap['personSign'] = personSign;
      }

      await httpInstance.post(
        url: 'user/modify/info',
        body: queryMap,
        complete: UserInfo.fromJson,
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
