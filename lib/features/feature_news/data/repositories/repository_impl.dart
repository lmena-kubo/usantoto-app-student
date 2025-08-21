

import 'package:easy_localization/easy_localization.dart';
import 'package:santoto/features/feature_news/data/params/params_get_news.dart';

import '../../../../core/utils/network_info.dart';
import '../../domain/domain.dart';

class NewsRepositoryImpl extends NewsRepositoryInterface {

  final NewsDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;

  NewsRepositoryImpl({required this.netWorkInfo,required this.dataSource});

  @override
  Future<Map<String, dynamic>> getNews(ParamsGetNews params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getNews(params);
  }

  @override
  Future<New> getNewDetail(int idNew) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getNewDetail(idNew);
  }

}