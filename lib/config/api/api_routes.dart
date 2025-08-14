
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



}

