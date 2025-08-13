

import '../../../../core/utils/network_info.dart';
import '../../domain/domain.dart';

class ExampleRepositoryImpl extends ExampleRepositoryInterface {

  final ExampleDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;

  ExampleRepositoryImpl({required this.netWorkInfo,required this.dataSource});

/*

  @override
  Future generateAccessToken() async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.generateAccessToken();
  }
   */

}