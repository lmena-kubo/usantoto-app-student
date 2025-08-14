
import 'package:santoto/features/feature_stereo/data/data.dart';
import 'package:santoto/features/feature_stereo/domain/entities/entities.dart';

import '../../../feature_onboarding/feature_onboarding.dart';

class CampusStreamMapper {

  static CampusStream campusStreamJsonToEntity(Map<String, dynamic> json) {
    return CampusStream(
      id: json["id"]??"",
      url: json["url"]??"",
      isLive:json["isLive"]??true,
      campus: json["campus"] != null ? CampusMapper.campusJsonToEntity(json["campus"]): null,
    );
  }

  static List<CampusStream> campusStreamsJsonToEntityList(Map<String, dynamic> json) {
    return json['data'] != null
        ? List<CampusStream>.from(
        json['data'].map((x) => campusStreamJsonToEntity(x)))
        : [];
  }
}