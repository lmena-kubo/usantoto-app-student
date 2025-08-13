import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:santoto/features/feature_events/data/data.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';
import 'package:santoto/features/feature_stereo/presentation/presentation.dart';

import 'core/core.dart';
import 'features/feature_onboarding/feature_onboarding.dart';

GetIt locator = GetIt.instance;

Future dependencyInjection() async {
  _setNetworkInfo();
  _registerAuth();
  _setUpDataSources();
  _setUpRepositories();
  _setUpUseCasesOnboarding();
  _setUpUseCasesEvent();
  _setUpProviders();
}

_setUpDataSources(){
  locator.registerLazySingleton<LoginDatasourceInterface>(
        () => LoginDataSourceImpl(),
  );

  locator.registerLazySingleton<EventDatasourceInterface>(
        () => EventDataSourceImpl(),
  );
}

_setUpRepositories() {
  locator.registerLazySingleton<LoginRepositoryInterface>(
        () => LoginRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );
  locator.registerLazySingleton<EventRepositoryInterface>(
        () => EventRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );
}

_setUpUseCasesOnboarding(){
  locator.registerSingleton<UseCaseGenerateAccessToken>(
    UseCaseGenerateAccessToken(repository: locator()),
  );

  locator.registerSingleton<UseCaseLogin>(
    UseCaseLogin(repository: locator()),
  );
}

_setUpUseCasesEvent(){

  locator.registerSingleton<UseCaseGetEvents>(
    UseCaseGetEvents(repository: locator()),
  );
  locator.registerSingleton<UseCaseGetEvenDetail>(
    UseCaseGetEvenDetail(repository: locator()),
  );

}


_setUpProviders(){

  locator.registerSingleton<LoginProvider>(
    LoginProvider(useCaseGenerateAccessToken: locator(),useCaseLogin: locator()
    ),
  );

  locator.registerSingleton<TourProvider>(
    TourProvider(),
  );

  locator.registerSingleton<EventProvider>(
    EventProvider(useCaseGetEvenDetail: locator(),
    useCaseGetEvents: locator()),
  );

  locator.registerSingleton<StereoProvider>(
    StereoProvider(),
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

