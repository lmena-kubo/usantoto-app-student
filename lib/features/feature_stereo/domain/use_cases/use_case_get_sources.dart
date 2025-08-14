
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_stereo/data/data.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class UseCaseGetSources extends UseCase<dynamic,ParamsGetSources>{

  final StereoRepositoryInterface repository;

  UseCaseGetSources({required this.repository});

  @override
  Future call(ParamsGetSources params) {
    return repository.getSourcesStereo(params);
  }

}