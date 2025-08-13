

import '../../../../core/utils/network_info.dart';
import '../../domain/domain.dart';

class StereoRepositoryImpl extends StereoRepositoryInterface {

  final StereoDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;

  StereoRepositoryImpl({required this.netWorkInfo,required this.dataSource});

/*

  @override
  Future generateAccessToken() async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.generateAccessToken();
  }
   */

}