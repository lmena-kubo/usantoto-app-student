
import 'package:santoto/features/feature_directory/domain/entities/directory.dart';

import '../../data/data.dart';

abstract class DirectoryRepositoryInterface {

  Future<Map<String,dynamic>> getDirectories(ParamsDirectories params);

  Future<Directory> getDetailDirectory(int idDirectory);

  Future<Map<String,dynamic>> getDependencies();

}