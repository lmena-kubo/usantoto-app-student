
import 'package:santoto/features/feature_events/data/params/params_get_events.dart';

import '../../../../../config/api/api.dart';
import '../../../../feature_events/data/mappers/event_mapper.dart';
import '../../../../feature_news/data/data.dart';
import '../../../feature_home.dart';

class HomeDataSourceImpl implements HomeDatasourceInterface {


  @override
  Future<Map<String, dynamic>> getNews(ParamsGetNews params) async {
    final response = await ApiService.instance.post(
        ApiRoutes.apiGetNews,
        body: NewMapper.paramsGetNews(params)
    );

    final json = response.data as Map<String, dynamic>;

    return {
      "data":NewMapper.newsJsonToEntityList(json["data"]),
      "rows":json["data"]["total"]
    };
  }

  @override
  Future<Map<String, dynamic>> getEvents(ParamsGetEvents params) async {
    final response = await ApiService.instance.post(
        ApiRoutes.apiGetEvents,
        body: EventMapper.paramsGetEvents(params)
    );

    final json = response.data as Map<String, dynamic>;

    return {
      "rows":json["data"]["total"],
      "data":EventMapper.eventsJsonToEntityList(json["data"])
    };
  }

}