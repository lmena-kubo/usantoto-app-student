
import 'package:santoto/core/use_case/use_case.dart';
import 'package:santoto/features/feature_directory/directory.dart';

class UseCaseGetDirectories extends UseCase<dynamic,ParamsDirectories>{

  final DirectoryRepositoryInterface repository;

  UseCaseGetDirectories({required this.repository});

  @override
  Future call(ParamsDirectories params) {
    return repository.getDirectories(params);
  }



}