
import 'environment.dart';


class ApiRoutes {
  ApiRoutes._();

  static final String baseUrl = Environment.apiUrl;
  static final String generateAccessToken = '${baseUrl}CDE/generate-access-token';
  static final String apiLogin = '${baseUrl}onboarding/login';
  static final String apiAccessToken = '${baseUrl}CDE/generate-access-token';
  static final String apiGetTypeDocuments = '${baseUrl}system/type-documents';
  static final String apiGetCountries = '${baseUrl}system/get-countries';
  static final String apiCreateAccount = '${baseUrl}onboarding/create-account';
  static final String apiValidateEmail = '${baseUrl}onboarding/password-recovery';
  static final String apiValidateTokenEmail = '${baseUrl}onboarding/verify-token';
  static final String apiChangePassword = '${baseUrl}onboarding/update-password';
  static final String apiVerifyInfo = '${baseUrl}onboarding/verify';
  static final String apiVerifyAccount = '${baseUrl}onboarding/verify-account';
  static final String apiGetLinkSupport = '${baseUrl}system/support-link';
  static final String apiSendInfoMilitant = '${baseUrl}profile/militan/send';
  static final String apiGetInfoMilitant = '${baseUrl}profile/militan/get-request';
  static final String apiGetParamsProfile = '${baseUrl}profile/get-params-update-profile';
  static final String apiUpdateProfile = '${baseUrl}profile/update';
  static final String apiGetProfile = '${baseUrl}profile';
  static final String apiGetBasicProfile = '${baseUrl}profile/basic-profile';
  static final String apiGetEducationLevel = '${baseUrl}profile/academics/educations-levels';
  static final String apiCreateAcademic = '${baseUrl}profile/academics/create';
  static final String apiGetAcademics = '${baseUrl}profile/academics/all';
  static final String apiDeleteAcademic = '${baseUrl}profile/academics';
  static final String apiUpdateAcademic = '${baseUrl}profile/academics/update';
  static final String apiGetAllCareers = '${baseUrl}profile/political-trajectory/all';
  static final String apiGetPositions = '${baseUrl}profile/political-trajectory/lists';
  static final String apiGetDepartments = '${baseUrl}system/get-departments';
  static final String apiGetCities = '${baseUrl}system/get-cities';
  static final String apiGetGenders = '${baseUrl}system/genders';
  static final String apiCreateCareer = '${baseUrl}profile/political-trajectory/create';
  static final String apiUpdateCareer = '${baseUrl}profile/political-trajectory/update';
  static final String apiDeleteCareer = '${baseUrl}profile/political-trajectory';
  static final String apiGetExperienceAll = '${baseUrl}profile/employment-experience/all';
  static final String apiGetDataJobs = '${baseUrl}profile/employment-experience/lists';
  static final String apiCreateJob = '${baseUrl}profile/employment-experience/create';
  static final String apiUpdateJob = '${baseUrl}profile/employment-experience/update';
  static final String apiDeleteJob = '${baseUrl}profile/employment-experience';
  static final String apiVerifyIdentity = '${baseUrl}profile/verify-identity';
  static final String apiVerifyPhone = '${baseUrl}profile/verify-cellphone';
  static final String apiValidateCode = '${baseUrl}profile/validate-code-cellphone';
  static final String apiUpdateIdentification = '${baseUrl}profile/update-identification';
  static final String apiUpdateResidence = '${baseUrl}profile/residence/update';
  static final String apiViewProfile = '${baseUrl}profile/basic-profile/information';

}

