
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_news/data/data.dart';

class UseCaseGetNewsHome extends UseCase<dynamic,ParamsGetNews>{

  final HomeRepositoryInterface repository;

  UseCaseGetNewsHome({required this.repository});

  @override
  Future call(ParamsGetNews params) {
    return repository.getNews(params);
  }


}