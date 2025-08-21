
import '../../../../feature_events/data/params/params_get_events.dart';
import '../../../../feature_news/data/data.dart';

abstract class HomeDatasourceInterface {

  Future<Map<String,dynamic>> getNews(ParamsGetNews params);

  Future<Map<String,dynamic>> getEvents(ParamsGetEvents params);

}