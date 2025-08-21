

import 'package:santoto/features/feature_news/data/data.dart';

import '../../../../config/api/api_routes.dart';
import '../../../../config/api/api_service.dart';
import '../../domain/domain.dart';

class NewsDataSourceImpl implements NewsDatasourceInterface {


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
  Future<New> getNewDetail(int idNew) async {
    final response = await ApiService.instance.get(
        "${ApiRoutes.apiGetNewDetail}/$idNew"
    );

    final json = response.data as Map<String, dynamic>;

    return NewMapper.newJsonToEntity(json["data"]);
  }


}