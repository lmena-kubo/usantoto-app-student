
import 'package:santoto/core/use_case/use_case.dart';
import 'package:santoto/features/feature_directory/directory.dart';

class UseCaseGetDetailDirectory extends UseCase<dynamic,int>{

  final DirectoryRepositoryInterface repository;

  UseCaseGetDetailDirectory({required this.repository});

  @override
  Future call(int idDirectory) {
    return repository.getDetailDirectory(idDirectory);
  }


}