
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

class UseCaseGetRoles extends UseCase<dynamic,NoParams>{

  final LoginRepositoryInterface repository;

  UseCaseGetRoles({required this.repository});

  @override
  Future call(NoParams params) {
    return repository.getRoles();
  }
}