

import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

abstract class LoginDatasourceInterface {

  Future<dynamic> generateAccessToken();

  Future<dynamic> login(ParamsLogin params);

  Future<List<String>> getRoles();

}