
import '../../new.dart';

abstract class NewsRepositoryInterface {

  Future<Map<String,dynamic>> getNews(ParamsGetNews params);

  Future<New> getNewDetail(int idNew);

}