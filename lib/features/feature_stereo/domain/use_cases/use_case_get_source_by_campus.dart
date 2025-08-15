
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_stereo/data/data.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class  UseCaseGetSourceByCampus extends UseCase<dynamic,ParamsGetSources>{

  final StereoRepositoryInterface repository;

  UseCaseGetSourceByCampus({required this.repository});

  @override
  Future call(ParamsGetSources params) {
    return repository.getSourceByCampus(params);
  }


}