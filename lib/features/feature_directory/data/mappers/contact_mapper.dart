import '../../directory.dart';

class ContactMapper {

  static Contact contactJsonToEntity(Map<String, dynamic> json) {
    return Contact(
      id: json["id"]??"",
      phoneNumber: json["phoneNumber"]??"",
      identification: json["identification"]??"",
      email: json["email"]??"",
      fullname:  json["fullname"]??"",
      identificationType: json["identificationType"]??"",
      lastName: json["lastName"]??"",
    );
  }


}