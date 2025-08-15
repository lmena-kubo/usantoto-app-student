

import 'package:santoto/features/feature_stereo/data/mappers/mappers.dart';
import 'package:santoto/features/feature_stereo/data/params/params_get_sources.dart';

import '../../../../config/api/api.dart';
import '../../domain/domain.dart';

class StereoDataSourceImpl implements StereoDatasourceInterface {
  @override
  Future<Map<String, dynamic>> getSourcesStereo(ParamsGetSources params) async {
    final response = await ApiService.instance.post(
        ApiRoutes.apiGetRadioResources,
        body: SourceStereoMapper.paramsGetStereoSource(params)
    );

    final json = response.data as Map<String, dynamic>;

    return {
      "rows":json["data"]["total"],
      "data":SourceStereoMapper.sourcesStereoJsonToEntityList(json["data"])
    };
  }

  @override
  Future<List<CampusStream>> getStreamsCampus() async {
    final response = await ApiService.instance.get(
        ApiRoutes.apiGetStreamsCampus
    );

    final json = response.data as Map<String, dynamic>;

    return CampusStreamMapper.campusStreamsJsonToEntityList(json);
  }

  @override
  Future<SourceStereo> getDetailSource(int sourceId) async {
    final response = await ApiService.instance.get(
        "${ApiRoutes.apiGetDetailSource}/$sourceId"
    );

    final json = response.data as Map<String, dynamic>;

    return SourceStereoMapper.sourceStereoJsonToEntity(json["data"]);
  }

  @override
  Future<Map<String, dynamic>> getSourceByCampus(ParamsGetSources params) async {
    final response = await ApiService.instance.post(
        ApiRoutes.apiGetSourceByCampus,
        body: SourceStereoMapper.paramsSourceCampusById(params)
    );

    final json = response.data as Map<String, dynamic>;

    return {
      "rows": json["data"]["total"],
      "data": SourceStereoMapper.sourcesStereoJsonToEntityList(json["data"])
    };
  }

}