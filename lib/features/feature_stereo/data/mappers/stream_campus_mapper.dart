
import 'package:santoto/features/feature_stereo/domain/entities/entities.dart';

import '../../../other_services/campus/data/mappers/campus_mapper.dart';

class CampusStreamMapper {

  static CampusStream campusStreamJsonToEntity(Map<String, dynamic> json) {
    return CampusStream(
      id: json["id"]??"",
      url: json["url"]??"",
      isLive:json["isLive"]??true,
      campus: json["campus"] != null ? CampusMapper.fromMap(json["campus"]): null,
    );
  }

  static List<CampusStream> campusStreamsJsonToEntityList(Map<String, dynamic> json) {
    return json['data'] != null
        ? List<CampusStream>.from(
        json['data'].map((x) => campusStreamJsonToEntity(x)))
        : [];
  }
}