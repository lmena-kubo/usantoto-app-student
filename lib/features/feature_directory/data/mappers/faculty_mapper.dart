import '../../directory.dart';

class FacultyMapper {

  static Faculty facultyJsonToEntity(Map<String, dynamic> json) {
    return Faculty(
      id: json["id"]??0,
      name: json["name"]??"",
    );
  }


}