
import 'package:santoto/features/feature_system/data/data.dart';

class ParamsDirectories {
  ParamsPagination pagination;
  String status;
  int facultyId;

  ParamsDirectories({
    required this.pagination,
    required this.status,
    this.facultyId = 0
  });
}