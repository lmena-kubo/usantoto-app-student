
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

import '../../../other_services/campus/campus.dart';

class Event {
  int id;
  String image;
  String name;
  String eventDateInit;
  String eventDateFinish;
  String timeInit;
  String timeFinish;
  String address;
  String description;
  String organizer;
  String intendedTo;
  String button;
  String url;
  String status;
  String createdAt;
  List<Campus> campus;

  Event({required this.id,
  required this.image,
  required this.name,
  required this.eventDateInit,
  required this.eventDateFinish,
  required this.timeInit,
  required this.timeFinish,
  required this.address,
  required this.description,
  required this.organizer,
  required this.intendedTo,
  required this.button,
  required this.url,
  required this.status,
  required this.createdAt,
  this.campus = const []});
}