import '../../../../../core/core.dart';
import '../../../../other_services/campus/data/mappers/campus_mapper.dart';
import '../../../feature_onboarding.dart';

class UserMapper {

  static User userJsonToEntity(Map<String, dynamic> json) {
    return User(
        id: json["id"]??"",
        type: json["type"]??"",
        photoUrl: json["photoUrl"]??"",
        lastName: json["lastName"]??"",
        fullname: json["fullname"]??"",
        deletedAt: json["deletedAt"]??"",
        email: json["email"]??"",
        securityCode: json["securityCode"]??"",
        userRole: json["userRole"]??"",
        verificationCode: json["verificationCode"]??"",
        identification: json["identification"]??"",
        phoneNumber:  json["phoneNumber"]??"",
        campus: json["campus"] != null ? CampusMapper.fromMap(json["campus"]) : null
    );
  }

  static Future<Map<String, dynamic>> paramsLogin(ParamsLogin params) async {

    final encryptedData = EncryptionUtil.encryptPwdIv(params.password);
    String version = await Utils().getVersion();
    final prefs = SharePreference();
    return {
      "email": params.email,
      "password": encryptedData['encrypted'],
      "iv": encryptedData['iv'],
      "platform": "backoffice",
      "type": "lc",
      "userRole":params.userRole,
      "pushToken": prefs.pushToken,
      "version": version
    };

  }

}