
import '../../directory.dart';

abstract class DirectoryRepositoryInterface {

  Future<Map<String,dynamic>> getDirectories(ParamsDirectories params);

  Future<Directory> getDetailDirectory(int idDirectory);

  Future<Map<String,dynamic>> getDependencies();

  Future<Contact> getDataUserContact();

  Future<Request> createContactUser(ParamsCrateContact params);

}