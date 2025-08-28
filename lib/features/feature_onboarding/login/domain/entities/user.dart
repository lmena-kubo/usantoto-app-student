
import '../../../../other_services/campus/campus.dart';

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
  String phoneNumber;
  String identification;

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
    this.campus,
    required this.identification,
    required this.phoneNumber
  });
}