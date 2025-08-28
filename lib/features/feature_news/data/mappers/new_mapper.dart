
import 'package:santoto/features/feature_events/event.dart';
import 'package:santoto/features/feature_news/data/data.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/other_services/campus/data/mappers/campus_mapper.dart';

import '../../domain/domain.dart';

class NewMapper {

  static New newJsonToEntity(Map<String, dynamic> json) {
    return New(
      id: json["id"]??0,
      status: json["status"]??"",
      createdAt:json["createdAt"]??"",
      name: json["name"]??"",
      image: json["image"]??"",
      url: json["url"]??"",
      intendedTo: json["intendedTo"]??"",
      notificationDate: json["notificationDate"]??"",
      notificationTime: json["notificationTime"]??"",
      subject: json["subject"]??"",
      text:  json["text"]??"",
      campus: json["campus"] != null ? CampusMapper.fromMap(json["campus"]): null,
      programs: programsJsonToEntityList(json)
    );
  }

  static List<New> newsJsonToEntityList(Map<String, dynamic> json) {
    return json['items'] != null
        ? List<New>.from(
        json['items'].map((x) => newJsonToEntity(x)))
        : [];
  }

  static List<Program> programsJsonToEntityList(Map<String, dynamic> json) {
    return json['programs'] != null
        ? List<Program>.from(
        json['programs'].map((x) => ProgramMapper.programJsonToEntity(x)))
        : [];
  }

  static Map<String, dynamic> paramsGetNews(ParamsGetNews params) {
    return {
      "filter": params.pagination.filter,
      "offset": params.pagination.offset,
      "limit": params.pagination.limit,
      "createdAt": params.createdAt
    };
  }

}