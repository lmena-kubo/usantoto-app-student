
import 'package:santoto/features/feature_directory/directory.dart';
import 'package:santoto/features/feature_onboarding/login/domain/entities/entities.dart';

import '../../../other_services/campus/campus.dart';

class Directory {

  int id;
  String image;
  String name;
  String email;
  String phone;
  String url;
  String status;
  String createdAt;
  Campus? campus;
  List<HelpType> helpTypes;
  Faculty? faculty;
  bool enableWhatsapp;
  bool enableAppointment;
  String wppPhone;

  Directory({
    required this.id,
    required this.image,
    required this.name,
    required this.email,
    required this.phone,
    required this.url,
    required this.status,
    required this.createdAt,
    this.campus,
    this.helpTypes = const [],
    required this.enableWhatsapp,
    required this.enableAppointment,
    required this.wppPhone,
    this.faculty
  });

}

class HelpType{
  int id;
  String name;

  HelpType({
    required this.id,
    required this.name
  });
}