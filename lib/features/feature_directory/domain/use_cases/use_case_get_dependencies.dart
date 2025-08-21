
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_directory/directory.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

class UseCaseGetDependencies extends UseCase<dynamic,NoParams>{

  final DirectoryRepositoryInterface repository;

  UseCaseGetDependencies({required this.repository});

  @override
  Future call(NoParams params) {
    return repository.getDependencies();
  }


}