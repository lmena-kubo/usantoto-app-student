

import '../../../../feature_events/data/data.dart';
import '../../../../feature_news/data/data.dart';

abstract class HomeRepositoryInterface {

  Future<Map<String,dynamic>> getNews(ParamsGetNews params);

  Future<Map<String,dynamic>> getEvents(ParamsGetEvents params);

}