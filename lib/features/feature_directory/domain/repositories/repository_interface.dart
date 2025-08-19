
import '../../data/data.dart';

abstract class DirectoryRepositoryInterface {

  Future<Map<String,dynamic>> getDirectories(ParamsDirectories params);

}