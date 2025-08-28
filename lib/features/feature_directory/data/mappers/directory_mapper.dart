import 'package:santoto/features/feature_directory/domain/domain.dart';
import 'package:santoto/features/feature_events/event.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/other_services/campus/data/mappers/campus_mapper.dart';

import '../../directory.dart';

class DirectoryMapper {

  static Directory directoryJsonToEntity(Map<String, dynamic> json) {
    return Directory(
      id: json["id"]??"",
      status: json["status"]??"",
      createdAt:json["createdAt"]??"",
      name: json["name"]??"",
      image: json["image"]??"",
      email: json["email"]??"",
      enableAppointment: json["enableAppointment"]??true,
      enableWhatsapp: json["enableWhatsapp"]??true,
      phone: json["phone"]??"",
      helpTypes: helpsTypeJsonToEntityList(json),
      url: json["url"]??"",
      wppPhone: json["wppPhone"]??"",
      faculty: json["faculty"]!=null ? FacultyMapper.facultyJsonToEntity(json["faculty"]):null,
      campus: json["campus"] != null ? CampusMapper.fromMap(json["campus"]): null,
    );
  }

  static HelpType helpTypeJsonToEntity(Map<String, dynamic> json) {
    return HelpType(
      id: json["id"]??"",
      name: json["name"]??"",
    );
  }

  static List<Directory> directoriesJsonToEntityList(Map<String, dynamic> json) {
    return json['items'] != null
        ? List<Directory>.from(
        json['items'].map((x) => directoryJsonToEntity(x)))
        : [];
  }

  static List<HelpType> helpsTypeJsonToEntityList(Map<String, dynamic> json) {
    return json['helpTypes'] != null
        ? List<HelpType>.from(
        json['helpTypes'].map((x) => helpTypeJsonToEntity(x)))
        : [];
  }

  static Map<String, dynamic> paramsGetDirectories(ParamsDirectories params) {
    return {
      "filter": params.pagination.filter,
      "offset": params.pagination.offset,
      "limit": params.pagination.limit,
      "status": params.status,
      "facultyId":params.facultyId == 0 ? "" : params.facultyId
    };
  }

}