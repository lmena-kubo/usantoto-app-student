
import 'package:easy_localization/easy_localization.dart';

import '../../../../../core/utils/network_info.dart';
import '../../../feature_onboarding.dart';

class LoginRepositoryImpl extends LoginRepositoryInterface {

  final LoginDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;


  LoginRepositoryImpl({required this.dataSource,required this.netWorkInfo});

  @override
  Future generateAccessToken() async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.generateAccessToken();
  }

  @override
  Future login(ParamsLogin params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.login(params);
  }

  @override
  Future<List<String>> getRoles() async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getRoles();
  }



}