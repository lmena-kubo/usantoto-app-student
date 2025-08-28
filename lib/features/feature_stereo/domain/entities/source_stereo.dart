

import '../../../other_services/campus/domain/entities/campus.dart';

class SourceStereo {
  int id;
  String name;
  String image;
  String type;
  String url;
  String recordDate;
  int duration;
  String status;
  String createdAt;
  Campus? campus;

  SourceStereo({
    required this.id,
    required this.name,
    required this.image,
    required this.type,
    required this.url,
    required this.recordDate,
    required this.duration,
    required this.status,
    required this.createdAt,
    this.campus
  });
}