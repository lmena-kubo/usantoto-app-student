
import 'package:santoto/core/use_case/use_case.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class UseCaseGetSourceDetail extends UseCase<dynamic,int>{

  final StereoRepositoryInterface repository;

  UseCaseGetSourceDetail({required this.repository});

  @override
  Future call(int sourceId) {
    return repository.getDetailSource(sourceId);
  }

}

