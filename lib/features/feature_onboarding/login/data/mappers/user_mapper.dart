import '../../../../../core/core.dart';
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
        campus: json["campus"] != null ? CampusMapper.campusJsonToEntity(json["campus"]) : null
    );
  }

  static Future<Map<String, dynamic>> paramsLogin(ParamsLogin params) async {

    final encryptedData = EncryptionUtil.encryptPwdIv(params.password);
    String version = await Utils().getVersion();
    final prefs = SharePreference();
    return {
      "email": "camiloandres@mail.com",
      "password": "h+BwSB2HcGY1Wm5RA2G4DA==",
      "iv": "d2ca18cfd3c3ecebdc86bae05539490a",
      "platform": "backoffice",
      "type": "lc",
      "pushToken": "",
      "version": "1.0.0"
    };
    /*return {
      "email": params.email,
      "password": encryptedData['encrypted'],
      "iv": encryptedData['iv'],
      "platform": "backoffice",
      "type": "lc",
      "pushToken": prefs.pushToken,
      "version": version
    };*/

  }

}