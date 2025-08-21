
import 'package:santoto/features/feature_system/data/data.dart';

class ParamsDirectories {
  ParamsPagination pagination;
  String status;
  int dependencyId;

  ParamsDirectories({
    required this.pagination,
    required this.status,
    this.dependencyId = 0
  });
}