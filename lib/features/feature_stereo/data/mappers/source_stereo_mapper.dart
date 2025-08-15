
import 'package:santoto/features/feature_stereo/data/data.dart';
import 'package:santoto/features/feature_stereo/domain/entities/entities.dart';

import '../../../feature_onboarding/feature_onboarding.dart';

class SourceStereoMapper {
  static SourceStereo sourceStereoJsonToEntity(Map<String, dynamic> json) {
    return SourceStereo(
      id: json["id"]??"",
      status: json["status"]??"",
      createdAt:json["createdAt"]??"",
      name: json["name"]??"",
      image: json["image"]??"",
      url: json["url"]??"",
      duration: json["duration"]??0,
      recordDate: json["recordDate"]??"",
      type: json["type"]??"",
      campus: json["campus"] != null ? CampusMapper.campusJsonToEntity(json["campus"]): null,
    );
  }

  static Map<String, dynamic> paramsGetStereoSource(ParamsGetSources params) {
    return {
      "filter": params.pagination.filter,
      "recordDate": params.recordDate,
      "type": params.type,
      "offset": params.pagination.offset,
      "limit": params.pagination.limit,
      "status": params.status
    };
  }

  static Map<String, dynamic> paramsSourceCampusById(ParamsGetSources params) {
    return {
      "filter": params.pagination.filter,
      "type": params.type,
      "offset": params.pagination.offset,
      "limit": params.pagination.limit,
      "campusId":params.campusId == 0 ? "" : params.campusId
    };
  }

  static List<SourceStereo> sourcesStereoJsonToEntityList(Map<String, dynamic> json) {
    return json['items'] != null
        ? List<SourceStereo>.from(
        json['items'].map((x) => sourceStereoJsonToEntity(x)))
        : [];
  }
}