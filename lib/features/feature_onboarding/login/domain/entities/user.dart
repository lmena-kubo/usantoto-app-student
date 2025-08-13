
import '../../../feature_onboarding.dart';

class User {
  String id;
  String fullname;
  String lastName;
  String userRole;
  String email;
  String photoUrl;
  String type;
  String verificationCode;
  String securityCode;
  String deletedAt;
  Campus? campus;

  User({
    required this.id,
    required this.fullname,
    required this.lastName,
    required this.userRole,
    required this.email,
    required this.photoUrl,
    required this.type,
    required this.verificationCode,
    required this.securityCode,
    required this.deletedAt,
    this.campus
  });
}