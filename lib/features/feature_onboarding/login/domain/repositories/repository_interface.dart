

import '../../../feature_onboarding.dart';

abstract class LoginRepositoryInterface {

  Future<dynamic> generateAccessToken();

  Future<dynamic> login(ParamsLogin params);

  Future<List<String>> getRoles();

}