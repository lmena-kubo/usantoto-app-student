

import 'package:santoto/features/feature_directory/data/data.dart';

abstract class DirectoryDatasourceInterface {

  Future<Map<String,dynamic>> getDirectories(ParamsDirectories params);


}