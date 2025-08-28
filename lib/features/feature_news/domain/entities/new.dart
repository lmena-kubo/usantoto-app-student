
import 'package:santoto/features/feature_news/new.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

import '../../../other_services/campus/campus.dart';

class New {
  int id;
  String name;
  String image;
  String intendedTo;
  String url;
  String subject;
  String text;
  String notificationDate;
  String notificationTime;
  String status;
  String createdAt;
  Campus? campus;
  List<Program> programs;

  New({
    required this.id,
    required this.name,
    required this.image,
    required this.intendedTo,
    required this.url,
    required this.subject,
    required this.text,
    required this.notificationDate,
    required this.notificationTime,
    required this.status,
    required this.createdAt,
    this.campus,
    this.programs = const []
  });
}