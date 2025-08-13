
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

class UseCaseLogin extends UseCase<dynamic,ParamsLogin>{

  final LoginRepositoryInterface repository;

  UseCaseLogin({required this.repository});

  @override
  Future call(ParamsLogin params) {
    return repository.login(params);
  }

}