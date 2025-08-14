
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class UseCaseGetCampusStream extends UseCase<dynamic,NoParams>{

  final StereoRepositoryInterface repository;

  UseCaseGetCampusStream({required this.repository});

  @override
  Future call(NoParams params) {
    return repository.getStreamsCampus();
  }


}