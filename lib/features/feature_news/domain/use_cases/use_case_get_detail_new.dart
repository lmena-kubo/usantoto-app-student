
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_news/domain/domain.dart';

class UseCaseGetNewDetail extends UseCase<dynamic,int>{

  final NewsRepositoryInterface repository;

  UseCaseGetNewDetail({required this.repository});

  @override
  Future call(int idNew) {
    return repository.getNewDetail(idNew);
  }


}