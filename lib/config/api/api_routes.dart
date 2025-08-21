
import 'environment.dart';


class ApiRoutes {
  ApiRoutes._();

  static final String baseUrl = Environment.apiUrl;
  static final String generateAccessToken = '${baseUrl}UST/generate-access-token';
  static final String apiLogin = '${baseUrl}onboarding/login';
  static final String apiGetEvents = '${baseUrl}event/get-events';
  static final String apiGetDetailEvent = '${baseUrl}event/get-event';
  static final String apiGetRoles = '${baseUrl}values/get-roles';
  static final String apiGetRadioResources = '${baseUrl}radio/get-radio-resources';
  static final String apiGetStreamsCampus = '${baseUrl}radio/get-radio-streaming';
  static final String apiGetDetailSource = '${baseUrl}radio/get-radio-detail';
  static final String apiGetSourceByCampus = '${baseUrl}radio/get-campus-radio';
  static final String apiGetDirectories = '${baseUrl}directory/get-dependencies';
  static final String apiGetDetailDirectory = '${baseUrl}directory/get-dependency';
  static final String apiGetDependencies = '${baseUrl}directory/get-dependencies';
  static final String apiGetDataContactUser = '${baseUrl}contact/get-user';
  static final String apiCreateContact = '${baseUrl}contact/create-contact';



  static final String apiGetNews = '${baseUrl}news/get-news';
  static final String apiGetNewDetail = '${baseUrl}news/news-detail';






}

