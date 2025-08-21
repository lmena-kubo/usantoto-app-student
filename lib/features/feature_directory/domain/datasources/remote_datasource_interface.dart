

import 'package:santoto/features/feature_directory/data/data.dart';
import 'package:santoto/features/feature_directory/domain/domain.dart';

abstract class DirectoryDatasourceInterface {

  Future<Map<String,dynamic>> getDirectories(ParamsDirectories params);

  Future<Directory> getDetailDirectory(int idDirectory);

  Future<Map<String,dynamic>> getDependencies();

  Future<Contact> getDataUserContact();

  Future<Request> createContactUser(ParamsCrateContact params);


}