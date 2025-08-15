
import 'package:santoto/features/feature_system/data/data.dart';

class ParamsGetSources {
  ParamsPagination pagination;
  String recordDate;
  String type;
  String status;
  int campusId;

  ParamsGetSources({
    required this.pagination,
    required this.recordDate,
    required this.type,
    required this.status,
    this.campusId = 0
});

}