
import 'package:santoto/features/feature_directory/directory.dart';
import 'package:santoto/features/feature_news/domain/domain.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

import '../../../other_services/campus/campus.dart';

class Request {
  int id;
  String fullname;
  String roleType;
  String identification;
  String identificationType;
  String email;
  String phoneNumber;
  String subject;
  String message;
  Program? program;
  Campus? campus;
  Dependency? dependency;
  String status;
  String createdAt;
  String updatedAt;

  Request({
    required this.id,
    required this.fullname,
    required this.roleType,
    required this.identification,
    required this.identificationType,
    required this.email,
    required this.phoneNumber,
    required this.subject,
    required this.message,
    this.program,
    this.campus,
    this.dependency,
    required this.status,
    required this.createdAt,
    required this.updatedAt
  });
}