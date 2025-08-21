

import 'package:easy_localization/easy_localization.dart';
import 'package:santoto/features/feature_events/data/params/params_get_events.dart';
import 'package:santoto/features/feature_news/data/params/params_get_news.dart';

import '../../../../../core/core.dart';
import '../../domain/domain.dart';

class HomeRepositoryImpl extends HomeRepositoryInterface {

  final HomeDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;

  HomeRepositoryImpl({required this.netWorkInfo,required this.dataSource});

  @override
  Future<Map<String, dynamic>> getNews(ParamsGetNews params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getNews(params);
  }

  @override
  Future<Map<String, dynamic>> getEvents(ParamsGetEvents params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getEvents(params);
  }


}