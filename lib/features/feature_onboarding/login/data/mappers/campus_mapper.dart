import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

class CampusMapper {

  static Campus campusJsonToEntity(Map<String, dynamic> json) {
    return Campus(
        id: json["id"]??0,
        deletedAt: json["deletedAt"]??"",
        createdAt: json["createdAt"]??"",
        name: json["name"]??"",
        status: json["status"]??"",
        updatedAt:  json["updatedAt"]??""
    );
  }

}