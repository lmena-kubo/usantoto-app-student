
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_directory/directory.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

class UseCaseGetDataContact extends UseCase<dynamic,NoParams>{

  final DirectoryRepositoryInterface repository;

  UseCaseGetDataContact({required this.repository});

  @override
  Future call(NoParams params) async {
    return repository.getDataUserContact();
  }


}