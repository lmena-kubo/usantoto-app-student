
import 'package:santoto/features/feature_news/data/data.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/other_services/campus/data/mappers/campus_mapper.dart';

import '../../directory.dart';

class RequestMapper {

  static Request requestJsonToEntity(Map<String, dynamic> json) {
    return Request(
      id: json["id"]??0,
      phoneNumber: json["phoneNumber"]??"",
      identification: json["identification"]??"",
      email: json["email"]??"",
      fullname:  json["fullname"]??"",
      identificationType: json["identificationType"]??"",
      updatedAt: json["updatedAt"]??"",
      status: json["status"]??"",
      createdAt: json["createdAt"]??"",
      message: json["message"]??"",
      roleType: json["roleType"]??"",
      subject: json["subject"]??"",
      campus: json["campus"] != null ? CampusMapper.fromMap(json["campus"]):null,
      dependency: json["dependency"] != null ? DependencyMapper.dependencyJsonToEntity(json["dependency"] ):null,
      program: json["program"] !=null ? ProgramMapper.programJsonToEntity(json["program"]) : null
    );
  }

  static Map<String,dynamic> paramsCreateRequest(ParamsCrateContact params){
    return {
      "subject":params.subject,
      "message":params.message,
      "dependencyId": params.dependencyId
    };
  }


}