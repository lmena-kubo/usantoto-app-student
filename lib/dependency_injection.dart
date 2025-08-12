import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';

import 'core/core.dart';
import 'features/feature_onboarding/feature_onboarding.dart';

GetIt locator = GetIt.instance;

Future dependencyInjection() async {
  _setNetworkInfo();
  _registerAuth();
  _setUpDataSources();
  _setUpRepositories();
  _setUpUseCasesOnboarding();
  _setUpProviders();
}

_setUpDataSources(){
 /* locator.registerLazySingleton<LoginDatasourceInterface>(
        () => LoginDataSourceImpl(),
  );

 */


}

_setUpRepositories() {
  /*locator.registerLazySingleton<LoginRepositoryInterface>(
        () => LoginRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );*/
}

_setUpUseCasesOnboarding(){
  /*locator.registerSingleton<LoginUseCase>(
    LoginUseCase(repository: locator()),
  );*/
}


_setUpProviders(){

  locator.registerSingleton<LoginProvider>(
    LoginProvider(),
  );

  locator.registerSingleton<TourProvider>(
    TourProvider(),
  );

  locator.registerSingleton<EventProvider>(
    EventProvider(),
  );

}

_setNetworkInfo(){
  locator.registerLazySingleton<NetWorkInfo>(
        () => NetWorkInfoImpl(
      connectionChecker: locator(),
    ),
  );

  locator.registerLazySingleton(() => InternetConnectionChecker.instance);
}

_registerAuth(){
  locator.registerLazySingleton(
        () => AuthProvider(),
  );
}

