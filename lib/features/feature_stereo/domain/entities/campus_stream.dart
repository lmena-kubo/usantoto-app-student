

import '../../../other_services/campus/domain/entities/campus.dart';

class CampusStream {
  int id;
  String url;
  bool isLive;
  Campus? campus;

  CampusStream({
    required this.id,
    required this.url,
    required this.isLive,
    this.campus
  });
}