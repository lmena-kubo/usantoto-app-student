
import '../../new.dart';

abstract class NewsDatasourceInterface {

  Future<Map<String,dynamic>> getNews(ParamsGetNews params);

  Future<New> getNewDetail(int idNew);

}