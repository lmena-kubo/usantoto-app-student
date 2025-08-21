
import 'package:santoto/features/feature_events/event.dart';
import 'package:santoto/features/feature_news/data/data.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

import '../../domain/domain.dart';

class ProgramMapper {

  static Program programJsonToEntity(Map<String, dynamic> json) {
    return Program(
      id: json["id"]??0,
      name: json["name"]??""
    );
  }

  static List<Program> programsJsonToEntityList(Map<String, dynamic> json) {
    return json['items'] != null
        ? List<Program>.from(
        json['items'].map((x) => programJsonToEntity(x)))
        : [];
  }

}