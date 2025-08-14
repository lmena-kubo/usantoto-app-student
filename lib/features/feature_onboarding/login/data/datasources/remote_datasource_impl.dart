
import 'dart:convert';

import '../../../../../config/api/api.dart';
import '../../../../../core/core.dart';
import '../../../feature_onboarding.dart';

class LoginDataSourceImpl implements LoginDatasourceInterface {

  final secureStorage = SecureStorage();
  final _prefs = SharePreference();

  @override
  Future generateAccessToken() async {
    final response = await ApiService.instance.get(
        ApiRoutes.generateAccessToken
    );

    final json = response.data as Map<String, dynamic>;

    secureStorage.saveAccessToken(json["data"]["accessToken"]);

    return json["message"];
  }

  @override
  Future login(ParamsLogin params) async {

    final response = await ApiService.instance.post(
        ApiRoutes.apiLogin,
        body: await UserMapper.paramsLogin(params)
    );

    final json = response.data as Map<String, dynamic>;

    secureStorage.saveAuthToken(json["data"]["authToken"]);
    secureStorage.saveDataUser(jsonEncode(json["data"]["user"]));

    return json["message"];
  }

  @override
  Future<List<String>> getRoles() async {
    final response = await ApiService.instance.get(
        ApiRoutes.apiGetRoles
    );

    final json = response.data as Map<String, dynamic>;

    return List<String>.from(json['data'].map((x) => x));
  }


}