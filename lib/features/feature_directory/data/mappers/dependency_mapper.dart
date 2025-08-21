import '../../directory.dart';

class DependencyMapper {

  static Dependency dependencyJsonToEntity(Map<String, dynamic> json) {
    return Dependency(
      id: json["id"]??0,
      name: json["name"]??"",
    );
  }


  static List<Dependency> dependenciesTypeJsonToEntityList(Map<String, dynamic> json) {
    return json['data'] != null
        ? List<Dependency>.from(
        json['data'].map((x) => dependencyJsonToEntity(x)))
        : [];
  }


}