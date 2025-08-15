

import 'package:easy_localization/easy_localization.dart';
import 'package:santoto/features/feature_stereo/data/params/params_get_sources.dart';

import '../../../../core/utils/network_info.dart';
import '../../domain/domain.dart';

class StereoRepositoryImpl extends StereoRepositoryInterface {

  final StereoDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;

  StereoRepositoryImpl({required this.netWorkInfo,required this.dataSource});

  @override
  Future<Map<String, dynamic>> getSourcesStereo(ParamsGetSources params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getSourcesStereo(params);
  }

  @override
  Future<List<CampusStream>> getStreamsCampus() async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getStreamsCampus();
  }

  @override
  Future<SourceStereo> getDetailSource(int sourceId) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getDetailSource(sourceId);
  }

  @override
  Future<Map<String, dynamic>> getSourceByCampus(ParamsGetSources params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getSourceByCampus(params);
  }


}