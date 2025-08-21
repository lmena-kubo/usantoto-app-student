
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_news/data/data.dart';
import 'package:santoto/features/feature_news/domain/domain.dart';

class UseCaseGetNews extends UseCase<dynamic,ParamsGetNews>{

  final NewsRepositoryInterface repository;

  UseCaseGetNews({required this.repository});

  @override
  Future call(ParamsGetNews params) {
    return repository.getNews(params);
  }

}